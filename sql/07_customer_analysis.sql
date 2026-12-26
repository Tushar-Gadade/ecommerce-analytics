
WITH customer_purchases AS (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM order_fact
    WHERE order_status = 'delivered'
        AND customer_unique_id IS NOT NULL
        AND order_purchase_timestamp >= DATE '2016-09-04'
        AND order_purchase_timestamp < DATE '2018-10-18'
    GROUP BY customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(order_count) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_count = 1
    ) AS one_time_customers,

    COUNT(*) FILTER (
        WHERE order_count >= 2
    ) AS repeat_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_count >= 2
        ) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS repeat_purchase_rate_pct,

    ROUND(AVG(order_count), 4) AS purchase_frequency

FROM customer_purchases;

