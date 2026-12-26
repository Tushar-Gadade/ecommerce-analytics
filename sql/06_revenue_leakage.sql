SELECT
    COALESCE(order_status, 'combined') AS status,
    COUNT(*) AS affected_orders,

    ROUND(
        COUNT(*) * 100.0
        / NULLIF((SELECT COUNT(*) FROM order_fact), 0),
        2
    ) AS affected_rate_pct,

    COUNT(*) FILTER (
        WHERE known_item_price_count > 0
    ) AS orders_with_known_value,

    COUNT(*) FILTER (
        WHERE COALESCE(known_item_price_count, 0) = 0
    ) AS orders_without_known_value,

    ROUND(
        COUNT(*) FILTER (
            WHERE known_item_price_count > 0
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS value_coverage_pct,

    ROUND(
        SUM(merchandise_value) FILTER (
            WHERE known_item_price_count > 0
        )::numeric, 2
    ) AS leakage_proxy

FROM order_fact
WHERE order_status IN ('canceled', 'unavailable')
GROUP BY GROUPING SETS ((order_status), ());






WITH segment_performance AS (
    SELECT
        CASE
            WHEN GROUPING(seller_id) = 0
                THEN 'Seller'
            ELSE 'Category'
        END AS segment_type,

        CASE
            WHEN GROUPING(seller_id) = 0
                THEN seller_id::text
            ELSE COALESCE(
                product_category_reporting, 'Unknown'
            )
        END AS segment,

        COUNT(DISTINCT order_id) AS total_orders,

        COUNT(DISTINCT order_id) FILTER (
            WHERE order_status = 'canceled'
        ) AS cancelled_orders,

        COUNT(DISTINCT order_id) FILTER (
            WHERE order_status = 'unavailable'
        ) AS unavailable_orders,

        SUM(usable_item_price) FILTER (
            WHERE order_status IN ('canceled', 'unavailable')
        )::numeric AS leakage_value

    FROM item_fact
    GROUP BY GROUPING SETS (
        (seller_id),
        (product_category_reporting)
    )
)
SELECT
    segment_type,
    segment,
    total_orders,
    cancelled_orders,
    unavailable_orders,

    ROUND(
        cancelled_orders * 100.0
        / NULLIF(total_orders, 0), 2
    ) AS cancellation_rate_pct,

    ROUND(
        (cancelled_orders + unavailable_orders) * 100.0
        / NULLIF(total_orders, 0), 2
    ) AS affected_rate_pct,

    ROUND(leakage_value, 2) AS leakage_proxy,

    ROUND(
        leakage_value * 100.0
        / NULLIF(
            SUM(leakage_value) OVER (
                PARTITION BY segment_type
            ), 0
        ), 2
    ) AS leakage_share_pct

FROM segment_performance
ORDER BY segment_type, leakage_proxy DESC NULLS LAST;




