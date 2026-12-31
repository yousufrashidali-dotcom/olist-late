.header on
.mode box


SELECT COUNT(*) as n_rows
FROM eligible_orders
JOIN customers ON eligible_orders.customer_id = customers.customer_id;

SELECT COUNT(*) as n_rows, COUNT(DISTINCT eligible_orders.order_id) as orders
FROM eligible_orders
JOIN order_items ON eligible_orders.order_id = order_items.order_id;

SELECT COUNT(*) AS n, orders.order_status
FROM orders
LEFT JOIN order_items ON orders.order_id = order_items.order_id
WHERE order_items.order_id IS NULL
GROUP BY orders.order_status
ORDER BY n DESC;

SELECT COUNT(*) AS n_rows
FROM order_items AS i
JOIN sellers AS s on i.seller_id = s.seller_id
JOIN products AS p on i.product_id = p.product_id;