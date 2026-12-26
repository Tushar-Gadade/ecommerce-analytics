-- View 1: Monthly Sales Performance

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::date
        AS purchase_month,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,

    SUM(merchandise_value) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_gmv

FROM order_fact
GROUP BY 1;
-- View 2: Customer Purchase Summary

CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    customer_unique_id,

    MIN(order_purchase_timestamp)::date
        AS first_purchase_date,

    MAX(order_purchase_timestamp)::date
        AS last_purchase_date,

    COUNT(DISTINCT order_id) AS delivered_orders,

    SUM(merchandise_value) AS delivered_gmv

FROM order_fact
WHERE order_status = 'delivered'
    AND customer_unique_id IS NOT NULL
GROUP BY customer_unique_id;

-- Query Plan: Before Index Creation

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    order_id,
    merchandise_value
FROM order_fact
WHERE order_status = 'delivered'
    AND order_purchase_timestamp >= '2018-07-01'
    AND order_purchase_timestamp < '2018-07-02';


-- Optimization: Partial Index for Delivered Order Analysis

CREATE INDEX IF NOT EXISTS
    idx_order_fact_delivered_purchase_ts
ON order_fact (order_purchase_timestamp)
WHERE order_status = 'delivered';

ANALYZE order_fact;

-- Query Plan: After Index Creation

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    order_id,
    merchandise_value
FROM order_fact
WHERE order_status = 'delivered'
    AND order_purchase_timestamp >= '2018-07-01'
    AND order_purchase_timestamp < '2018-07-02';


-- Validation: Reconcile Analytical View Totals

SELECT
    (SELECT SUM(delivered_orders)
     FROM vw_monthly_sales) AS monthly_total_orders,

    SUM(delivered_orders) AS customer_total_orders,

    COUNT(*) AS unique_customers,

    COUNT(*) FILTER (
        WHERE delivered_orders >= 2
    ) AS repeat_customers,

    (SELECT ROUND(SUM(delivered_gmv)::numeric, 2)
     FROM vw_monthly_sales) AS monthly_gmv,

    ROUND(SUM(delivered_gmv)::numeric, 2) AS customer_gmv

FROM vw_customer_summary;
