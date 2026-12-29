.header on
.mode box


SELECT order_delivered_customer_date, order_estimated_delivery_date
FROM orders
WHERE order_status = 'delivered' 
    AND date(order_delivered_customer_date) > date(order_estimated_delivery_date)
LIMIT 5;

SELECT COUNT(*) AS not_midnight
FROM orders
WHERE time(order_estimated_delivery_date) <> '00:00:00';

SELECT order_delivered_customer_date, order_estimated_delivery_date,
    CASE WHEN date(order_delivered_customer_date) > date(order_estimated_delivery_date) THEN 1 ELSE 0 END AS is_late
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL
LIMIT 10;


SELECT COUNT(*) AS eligible_orders_count
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date is NOT NULL
    AND order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-09-01';

SELECT order_id, order_delivered_customer_date, order_estimated_delivery_date
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
  AND date(order_delivered_customer_date) = date(order_estimated_delivery_date)
LIMIT 1;

SELECT order_id, is_late
FROM eligible_orders
WHERE order_id = '8563039e855156e48fccee4d611a3196';


SELECT order_id, order_delivered_customer_date, order_estimated_delivery_date
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
  AND date(order_delivered_customer_date) = date(order_estimated_delivery_date, '+1 day')
LIMIT 1;

SELECT order_id, is_late
FROM eligible_orders
WHERE order_id = '66e4624ae69e7dc89bd50222b59f581f';

SELECT order_id, is_late
FROM eligible_orders
WHERE order_id = '136cce7faa42fdb2cefd53fdc79a6098';


SELECT AVG(is_late) AS late_rate
FROM eligible_orders
WHERE order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-03-01';

SELECT COUNT(*) AS n_orders, AVG(is_late) AS late_rate
FROM eligible_orders
WHERE order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-03-01';