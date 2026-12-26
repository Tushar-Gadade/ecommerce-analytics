SELECT
    COUNT(*) AS delivered_orders,
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    ROUND(SUM(merchandise_value)::numeric, 2) AS delivered_gmv,
    ROUND(
        SUM(merchandise_value)::numeric
        / NULLIF(COUNT(*), 0), 2
    ) AS aov,
    COUNT(*) FILTER (
        WHERE has_complete_item_value
    ) AS orders_with_complete_item_value
FROM order_fact
WHERE order_status = 'delivered';




WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_purchase_timestamp)::date
            AS purchase_month,
        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
        ) AS delivered_orders,
        SUM(merchandise_value) FILTER (
            WHERE order_status = 'delivered'
        )::numeric AS gmv
    FROM order_fact
    GROUP BY 1
),
monthly_comparison AS (
    SELECT
        *,
        LAG(gmv) OVER (
            ORDER BY purchase_month
        ) AS previous_gmv,
        LAG(purchase_month) OVER (
            ORDER BY purchase_month
        ) AS previous_month,
        MIN(purchase_month) OVER () AS first_month,
        MAX(purchase_month) OVER () AS last_month
    FROM monthly_sales
)
SELECT
    purchase_month,
    delivered_orders,
    ROUND(gmv, 2) AS delivered_gmv,
    ROUND(previous_gmv, 2) AS previous_gmv,
    CASE
        WHEN previous_month = purchase_month - INTERVAL '1 month'
            AND previous_month > first_month
            AND purchase_month < last_month
        THEN ROUND(
            (gmv - previous_gmv)
            / NULLIF(previous_gmv, 0) * 100, 2
        )
        ELSE NULL
    END AS mom_growth_pct,
    CASE
        WHEN purchase_month IN (first_month, last_month)
            THEN 'Partial boundary month'
        WHEN delivered_orders = 0
            THEN 'No delivered orders'
        ELSE 'Observed month'
    END AS month_status
FROM monthly_comparison
ORDER BY purchase_month;




SELECT
    COALESCE(
        product_category_reporting, 'Unknown'
    ) AS category,
    COUNT(*) AS item_count,
    COUNT(DISTINCT order_id) AS delivered_orders,
    ROUND(SUM(usable_item_price)::numeric, 2) AS delivered_gmv
FROM item_fact
WHERE order_status = 'delivered'
GROUP BY 1
ORDER BY delivered_gmv DESC NULLS LAST;




SELECT
    customer_state,
    COUNT(*) AS delivered_orders,
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    ROUND(SUM(merchandise_value)::numeric, 2) AS delivered_gmv,
    ROUND(
        SUM(merchandise_value)::numeric
        / NULLIF(COUNT(*), 0), 2
    ) AS aov
FROM order_fact
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY delivered_gmv DESC NULLS LAST;




