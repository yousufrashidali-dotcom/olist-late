DROP VIEW IF EXISTS eligible_orders;

CREATE VIEW eligible_orders AS
SELECT order_id, customer_id, order_purchase_timestamp, order_estimated_delivery_date,
    CASE WHEN date(order_delivered_customer_date) > date(order_estimated_delivery_date) THEN 1 ELSE 0 END AS is_late
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date is NOT NULL
    AND order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-09-01';

SELECT COUNT(*) FROM eligible_orders;