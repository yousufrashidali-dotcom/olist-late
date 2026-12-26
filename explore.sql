.headers on
.mode box

SELECT order_id, order_status
FROM orders
LIMIT 5;


SELECT seller_id, price, freight_value
FROM order_items
LIMIT 10;

SELECT order_id, order_status
FROM orders
WHERE order_status <> 'delivered'
LIMIT 10;

SELECT order_id, price, freight_value
FROM order_items
WHERE freight_value > price
LIMIT 10;

SELECT COUNT(*) AS not_delivered
FROM orders
WHERE order_status <> 'delivered';

SELECT COUNT(*) AS fr_greater_than_price
FROM order_items
WHERE freight_value > price;

SELECT COUNT(*) AS no_of_items, COUNT(DISTINCT order_id) AS no_of_distinct_orders
FROM order_items
WHERE freight_value > price;
