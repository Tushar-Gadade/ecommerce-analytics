-- Q1: Inspect individual orders

SELECT
    order_id,
    customer_unique_id,
    order_status,
    order_purchase_timestamp,
    merchandise_value
FROM order_fact
ORDER BY order_purchase_timestamp, order_id
LIMIT 10;

-- Q2: Identify potential revenue leakage

SELECT
    order_id,
    order_status,
    merchandise_value,
    has_complete_item_value
FROM order_fact
WHERE order_status IN ('canceled', 'unavailable')
    AND merchandise_value IS NOT NULL
ORDER BY merchandise_value DESC, order_id
LIMIT 10;

-- Q3: Inspect unique order statuses

SELECT DISTINCT order_status
FROM orders
ORDER BY order_status;

-- Q4: Filter orders by purchase period

SELECT
    order_id,
    order_purchase_timestamp,
    merchandise_value
FROM order_fact
WHERE order_status = 'delivered'
    AND order_purchase_timestamp >= '2018-01-01'
    AND order_purchase_timestamp < '2018-02-01'
ORDER BY order_purchase_timestamp, order_id
LIMIT 10;

-- Q5: Filter customers by state and city

SELECT DISTINCT
    customer_unique_id,
    customer_city,
    customer_state
FROM customers
WHERE customer_state IN ('SP', 'RJ')
    AND customer_city LIKE 'sao%'
ORDER BY customer_state, customer_city, customer_unique_id
LIMIT 10;

-- Q6: Classify delivery performance

SELECT
    order_id,
    order_status,
    delivery_delay_days,
    CASE
        WHEN order_status <> 'delivered'
            THEN 'Not delivered'
        WHEN is_late IS NULL
            THEN 'Unknown'
        WHEN is_late = TRUE
            THEN 'Late'
        ELSE 'On time or early'
    END AS delivery_category
FROM order_fact
ORDER BY order_id
LIMIT 20;

-- Q7: Classify delivered orders by merchandise value

SELECT
    order_id,
    merchandise_value,
    CASE
        WHEN merchandise_value IS NULL THEN 'Unknown'
        WHEN merchandise_value < 100 THEN 'Low'
        WHEN merchandise_value < 500 THEN 'Medium'
        ELSE 'High'
    END AS value_category
FROM order_fact
WHERE order_status = 'delivered'
ORDER BY merchandise_value DESC NULLS LAST, order_id
LIMIT 20;


--Additional 

SELECT
    order_status,
    COUNT(*) AS order_count
FROM order_fact
WHERE order_status IN ('canceled', 'unavailable')
GROUP BY order_status
ORDER BY order_status;


SELECT
    CASE
        WHEN order_status <> 'delivered'
            THEN 'Not delivered'
        WHEN is_late IS NULL
            THEN 'Unknown'
        WHEN is_late = TRUE
            THEN 'Late'
        ELSE 'On time or early'
    END AS delivery_category,
    COUNT(*) AS order_count
FROM order_fact
GROUP BY delivery_category
ORDER BY delivery_category;
