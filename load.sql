DROP TABLE IF EXISTS orders; 

CREATE TABLE orders (
    order_id                      TEXT PRIMARY KEY,
    customer_id                   TEXT,
    order_status                  TEXT,
    order_purchase_timestamp      TEXT,
    order_approved_at             TEXT,
    order_delivered_carrier_date  TEXT,
    order_delivered_customer_date TEXT,
    order_estimated_delivery_date TEXT
);

.import --csv --skip 1 data/olist_orders_dataset.csv orders

SELECT COUNT(*) FROM orders
