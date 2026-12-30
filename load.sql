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

DROP TABLE IF EXISTS products;

CREATE TABLE products(

    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_length INTEGER,
    product_description_length INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER

);

.import --csv --skip 1 data/olist_products_dataset.csv products

SELECT COUNT(*) FROM products;

UPDATE products
SET product_category_name = NULLIF(product_category_name, ''),
    product_name_length = NULLIF(product_name_length, ''),
    product_description_length = NULLIF(product_description_length, ''),
    product_photos_qty = NULLIF(product_photos_qty, ''),
    product_weight_g = NULLIF(product_weight_g, ''),
    product_length_cm = NULLIF(product_length_cm, ''),
    product_height_cm = NULLIF(product_height_cm , ''),
    product_width_cm = NULLIF(product_width_cm, '');


DROP TABLE IF EXISTS order_payments;

CREATE TABLE order_payments(

    order_id TEXT,
    payment_sequential INTEGER,
    payment_type TEXT,
    payment_installments INTEGER,
    payment_value REAL,
    PRIMARY KEY(order_id, payment_sequential)

);

.import --csv --skip 1 data/olist_order_payments_dataset.csv order_payments

SELECT COUNT(*) FROM order_payments;

DROP TABLE IF EXISTS geolocation;

CREATE TABLE geolocation(

    geolocation_zip_code_prefix TEXT,
    geolocation_lat REAL,
    geolocation_lng REAL,
    geolocation_city TEXT,
    geolocation_state TEXT

);

.import --csv --skip 1 data/olist_geolocation_dataset.csv geolocation

SELECT COUNT(*) FROM geolocation;