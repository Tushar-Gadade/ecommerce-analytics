SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


SELECT
    s.seller_id,
    s.seller_state,
    COUNT(*) AS item_count,
    COUNT(DISTINCT i.order_id) AS order_count,
    ROUND(SUM(i.price)::numeric, 2) AS merchandise_value,
    ROUND(AVG(i.price)::numeric, 2) AS average_item_price
FROM order_items AS i
INNER JOIN sellers AS s
    ON i.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state
HAVING COUNT(DISTINCT i.order_id) >= 100
ORDER BY merchandise_value DESC;



SELECT
    COUNT(*) AS total_orders,
    COUNT(i.order_id) AS orders_with_items,
    COUNT(*) - COUNT(i.order_id) AS orders_without_items,
    SUM(i.item_count) AS total_items
FROM orders AS o
LEFT JOIN (
    SELECT
        order_id,
        COUNT(*) AS item_count
    FROM order_items
    GROUP BY order_id
) AS i
    ON o.order_id = i.order_id;



