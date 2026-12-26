WITH seller_performance AS (
    SELECT
        s.seller_id,
        s.seller_state,
        COUNT(DISTINCT i.order_id) AS order_count
    FROM order_items AS i
    JOIN sellers AS s
        ON i.seller_id = s.seller_id
    JOIN orders AS o
        ON i.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id, s.seller_state
)
SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY seller_state
            ORDER BY order_count DESC, seller_id
        ) AS row_num,
        RANK() OVER (
            PARTITION BY seller_state
            ORDER BY order_count DESC
        ) AS seller_rank,
        DENSE_RANK() OVER (
            PARTITION BY seller_state
            ORDER BY order_count DESC
        ) AS dense_rank
    FROM seller_performance
) AS ranked_sellers
WHERE row_num <= 5
ORDER BY seller_state, row_num;



WITH monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_purchase_timestamp)::date
            AS purchase_month,
        COUNT(*) AS order_count
    FROM orders
    WHERE order_status = 'delivered'
    GROUP BY 1
)
SELECT
    purchase_month,
    order_count,
    LAG(order_count) OVER (
        ORDER BY purchase_month
    ) AS previous_month_orders,
    LEAD(order_count) OVER (
        ORDER BY purchase_month
    ) AS next_month_orders,
    SUM(order_count) OVER () AS total_delivered_orders
FROM monthly_orders
ORDER BY purchase_month;




