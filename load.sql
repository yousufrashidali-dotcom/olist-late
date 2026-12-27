.bail on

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

UPDATE orders
SET order_approved_at = NULLIF(order_approved_at, ''), 
    order_delivered_carrier_date = NULLIF(order_delivered_carrier_date, ''),
    order_delivered_customer_date = NULLIF(order_delivered_customer_date, '');



SELECT COUNT(*) FROM orders;

DROP TABLE IF EXISTS order_items;

CREATE TABLE order_items (

    order_id                      TEXT,
    order_item_id                 INTEGER,
    product_id                    TEXT,
    seller_id                     TEXT,
    shipping_limit_date           TEXT,
    price                         REAL,
    freight_value                 REAL,
    PRIMARY KEY(order_id, order_item_id)


);


.import --csv --skip 1 data/olist_order_items_dataset.csv order_items

SELECT COUNT(*) FROM order_items;


DROP TABLE IF EXISTS customers;



CREATE TABLE customers(

    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT,
    customer_zip_code_prefix TEXT,
    customer_city TEXT,
    customer_state TEXT

);


.import --csv --skip 1 data/olist_customers_dataset.csv customers

SELECT COUNT(*) FROM customers;


DROP TABLE IF EXISTS sellers;

CREATE TABLE sellers (

    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix TEXT,
    seller_city TEXT,
    seller_state TEXT

);


.import --csv --skip 1 data/olist_sellers_dataset.csv sellers

SELECT COUNT(*) FROM sellers;