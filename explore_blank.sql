.headers on
.mode box

SELECT COUNT(*) AS blank_payments
FROM order_payments
WHERE payment_type = ''
   OR payment_installments = ''
   OR payment_value = '';

SELECT COUNT(*) AS blank_items
FROm order_items
WHERE product_id = ''
  OR seller_id = ''
  OR price = ''
  OR freight_value = '';


SELECT COUNT(*) AS blank_customers
FROM customers
WHERE customer_unique_id = ''
   OR customer_zip_code_prefix = ''
   OR customer_state = '';

SELECT COUNT(*) AS blank_seller
FROM sellers
WHERE seller_zip_code_prefix = ''
    OR seller_state = '';