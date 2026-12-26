--1 
SELECT
    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE valid_delivery_duration
    ) AS valid_duration_orders,

    ROUND(
        (AVG(delivery_duration_days) FILTER (
            WHERE valid_delivery_duration
        ))::numeric, 2
    ) AS avg_delivery_days,

    COUNT(*) FILTER (
        WHERE valid_late_delivery
    ) AS valid_late_delivery_orders,

    COUNT(*) FILTER (
        WHERE valid_late_delivery AND is_late
    ) AS late_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE valid_late_delivery AND is_late
        ) * 100.0
        / NULLIF(
            COUNT(*) FILTER (
                WHERE valid_late_delivery
            ), 0
        ), 2
    ) AS late_delivery_rate_pct,

    ROUND(SUM(total_freight)::numeric, 2)
        AS total_freight,

    ROUND(AVG(total_freight)::numeric, 2)
        AS avg_freight_per_order

FROM order_fact
WHERE order_status = 'delivered';



--2
SELECT
    CASE
        WHEN NOT COALESCE(valid_late_delivery, FALSE)
            OR is_late IS NULL
            THEN 'Unknown'
        WHEN is_late THEN 'Late'
        ELSE 'On time or early'
    END AS delivery_category,

    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE order_review_score BETWEEN 1 AND 5
    ) AS reviewed_orders,

    ROUND(
        (AVG(order_review_score) FILTER (
            WHERE order_review_score BETWEEN 1 AND 5
        ))::numeric, 2
    ) AS avg_review_score

FROM order_fact
WHERE order_status = 'delivered'
GROUP BY 1
ORDER BY avg_review_score DESC NULLS LAST;


--3
WITH seller_orders AS (
    SELECT
        seller_id,
        order_id,
        SUM(freight_value) AS seller_freight
    FROM item_fact
    GROUP BY seller_id, order_id
)
SELECT
    s.seller_id,

    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE o.valid_late_delivery
    ) AS eligible_delivery_orders,

    COUNT(*) FILTER (
        WHERE o.valid_late_delivery AND o.is_late
    ) AS late_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE o.valid_late_delivery AND o.is_late
        ) * 100.0
        / NULLIF(
            COUNT(*) FILTER (
                WHERE o.valid_late_delivery
            ), 0
        ), 2
    ) AS late_delivery_rate_pct,

    ROUND(SUM(s.seller_freight)::numeric, 2)
        AS total_freight,

    ROUND(
        (AVG(o.order_review_score) FILTER (
            WHERE o.order_review_score BETWEEN 1 AND 5
        ))::numeric, 2
    ) AS avg_review_score

FROM seller_orders AS s
JOIN order_fact AS o
    ON s.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id
ORDER BY delivered_orders DESC;


--4
