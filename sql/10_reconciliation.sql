-- KPI reconciliation: full dataset and July 2018

WITH scoped_orders AS (
    SELECT 'All' AS scope, o.*
    FROM order_fact o

    UNION ALL

    SELECT '2018-07' AS scope, o.*
    FROM order_fact o
    WHERE order_purchase_timestamp >= '2018-07-01'
      AND order_purchase_timestamp < '2018-08-01'
),

customer_frequency AS (
    SELECT
        scope,
        customer_unique_id,
        COUNT(DISTINCT order_id) AS frequency
    FROM scoped_orders
    WHERE order_status = 'delivered'
    GROUP BY scope, customer_unique_id
),

customer_metrics AS (
    SELECT
        scope,
        COUNT(*) AS delivered_customers,
        COUNT(*) FILTER (
            WHERE frequency >= 2
        ) AS repeat_customers
    FROM customer_frequency
    GROUP BY scope
),

order_metrics AS (
    SELECT
        scope,
        COUNT(*) AS total_orders,

        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
        ) AS delivered_orders,

        SUM(merchandise_value) FILTER (
            WHERE order_status = 'delivered'
        ) AS delivered_gmv,

        COUNT(*) FILTER (
            WHERE order_status = 'canceled'
        ) AS cancelled_orders,

        COUNT(*) FILTER (
            WHERE order_status = 'unavailable'
        ) AS unavailable_orders,

        COUNT(*) FILTER (
            WHERE order_status IN ('canceled', 'unavailable')
              AND merchandise_value IS NOT NULL
        ) AS known_value_orders,

        SUM(merchandise_value) FILTER (
            WHERE order_status IN ('canceled', 'unavailable')
        ) AS leakage_proxy,

        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
              AND valid_late_delivery
        ) AS eligible_orders,

        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
              AND valid_late_delivery
              AND is_late
        ) AS late_orders,

        AVG(delivery_duration_days) FILTER (
            WHERE order_status = 'delivered'
              AND valid_delivery_duration
        ) AS avg_delivery_days,

        AVG(total_freight) FILTER (
            WHERE order_status = 'delivered'
        ) AS avg_freight,

        AVG(order_review_score) FILTER (
            WHERE order_status = 'delivered'
        ) AS avg_review_score

    FROM scoped_orders
    GROUP BY scope
)

SELECT
    o.scope,
    total_orders,
    delivered_orders,
    ROUND(delivered_gmv::numeric, 2) AS delivered_gmv,
    ROUND(
        delivered_gmv::numeric / NULLIF(delivered_orders, 0),
        2
    ) AS aov,
    delivered_customers,
    repeat_customers,
    ROUND(
        100.0 * repeat_customers / NULLIF(delivered_customers, 0),
        2
    ) AS repeat_rate_pct,
    cancelled_orders,
    unavailable_orders,
    known_value_orders,
    ROUND(leakage_proxy::numeric, 2) AS leakage_proxy,
    ROUND(
        100.0 * known_value_orders /
        NULLIF(cancelled_orders + unavailable_orders, 0),
        2
    ) AS value_coverage_pct,
    eligible_orders,
    late_orders,
    ROUND(
        100.0 * late_orders / NULLIF(eligible_orders, 0),
        2
    ) AS late_rate_pct,
    ROUND(avg_delivery_days::numeric, 2) AS avg_delivery_days,
    ROUND(avg_freight::numeric, 2) AS avg_freight,
    ROUND(avg_review_score::numeric, 2) AS avg_review_score

FROM order_metrics o
JOIN customer_metrics c USING (scope)
ORDER BY scope DESC;