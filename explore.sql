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

SELECT COUNT(*) AS null_order_dates
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT COUNT(*) AS empty_order_dates
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT COUNT(*) AS empty_approved
FROM orders
WHERE order_approved_at IS NULL;


SELECT COUNT(*) AS empty_carrier
FROM orders
WHERE order_delivered_carrier_date IS NULL;

SELECT COUNT(*) AS delivered_no_date
FROM orders
WHERE order_status = 'delivered' 
    AND order_delivered_customer_date IS NULL;


SELECT order_id, order_status, order_delivered_customer_date
FROM orders
WHERE order_status <> 'delivered'
    AND order_delivered_customer_date IS NOT NULL;

SELECT COUNT(*) AS row_count, 
    COUNT(DISTINCT customer_id) AS distinct_customer_id, 
    COUNT(DISTINCT customer_unique_id) AS distinct_unique_customer_id
FROM customers;

