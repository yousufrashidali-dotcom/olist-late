.headers on
.mode box

SELECT COUNT(*) AS empty_category
FROM products
WHERE product_category_name is NULL;

SELECT COUNT(*) AS empty_weigth
FROM products
WHERE product_weight_g is NULL;

