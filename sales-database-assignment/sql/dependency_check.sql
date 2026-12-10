SELECT
    customer_id,
    COUNT(DISTINCT customer_name) AS name_count,
    COUNT(DISTINCT customer_email) AS email_count,
    COUNT(DISTINCT customer_phone) AS phone_count,
    COUNT(DISTINCT customer_city) AS city_count,
    COUNT(DISTINCT customer_state) AS state_count,
    COUNT(DISTINCT customer_country) AS country_count
FROM sales_data
GROUP BY customer_id
HAVING
    COUNT(DISTINCT customer_name) > 1
    OR COUNT(DISTINCT customer_email) > 1
    OR COUNT(DISTINCT customer_phone) > 1
    OR COUNT(DISTINCT customer_city) > 1
    OR COUNT(DISTINCT customer_state) > 1
    OR COUNT(DISTINCT customer_country) > 1;



SELECT
    product_id,
    COUNT(DISTINCT product_name) AS name_count,
    COUNT(DISTINCT product_category) AS category_count,
    COUNT(DISTINCT unit_price) AS price_count,
    COUNT(DISTINCT supplier_id) AS supplier_count
FROM sales_data
GROUP BY product_id
HAVING
    COUNT(DISTINCT product_name) > 1
    OR COUNT(DISTINCT product_category) > 1
    OR COUNT(DISTINCT unit_price) > 1
    OR COUNT(DISTINCT supplier_id) > 1;

SELECT
    supplier_id,
    COUNT(DISTINCT supplier_name) AS name_count,
    COUNT(DISTINCT supplier_country) AS country_count
FROM sales_data
GROUP BY supplier_id
HAVING
    COUNT(DISTINCT supplier_name) > 1
    OR COUNT(DISTINCT supplier_country) > 1;


SELECT
    employee_id,
    COUNT(DISTINCT employee_name) AS name_count,
    COUNT(DISTINCT employee_dept) AS department_count
FROM sales_data
GROUP BY employee_id
HAVING
    COUNT(DISTINCT employee_name) > 1
    OR COUNT(DISTINCT employee_dept) > 1;

SELECT
    order_id,
    COUNT(DISTINCT order_date) AS date_count,
    COUNT(DISTINCT customer_id) AS customer_count,
    COUNT(DISTINCT employee_id) AS employee_count,
    COUNT(DISTINCT payment_method) AS payment_count,
    COUNT(DISTINCT order_status) AS status_count,
    COUNT(DISTINCT shipping_date) AS shipping_count
FROM sales_data
GROUP BY order_id
HAVING
    COUNT(DISTINCT order_date) > 1
    OR COUNT(DISTINCT customer_id) > 1
    OR COUNT(DISTINCT employee_id) > 1
    OR COUNT(DISTINCT payment_method) > 1
    OR COUNT(DISTINCT order_status) > 1
    OR COUNT(DISTINCT shipping_date) > 1;



SELECT
    order_id,
    COUNT(DISTINCT order_date) AS date_count,
    COUNT(DISTINCT customer_id) AS customer_count,
    COUNT(DISTINCT employee_id) AS employee_count,
    COUNT(DISTINCT payment_method) AS payment_count,
    COUNT(DISTINCT order_status) AS status_count,
    COUNT(DISTINCT shipping_date) AS shipping_count
FROM sales_data
GROUP BY order_id
HAVING
    COUNT(DISTINCT order_date) > 1
    OR COUNT(DISTINCT customer_id) > 1
    OR COUNT(DISTINCT employee_id) > 1
    OR COUNT(DISTINCT payment_method) > 1
    OR COUNT(DISTINCT order_status) > 1
    OR COUNT(DISTINCT shipping_date) > 1
LIMIT 10;

SELECT
    order_id,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT shipping_date) AS different_shipping_dates,
    MIN(shipping_date) AS earliest_shipping_date,
    MAX(shipping_date) AS latest_shipping_date
FROM sales_data
GROUP BY order_id
HAVING COUNT(DISTINCT shipping_date) > 1
LIMIT 5;



SELECT *
FROM sales_data
WHERE order_id = 1008;

SELECT
    row_id,
    order_id,
    product_id,
    product_name,
    shipping_date
FROM sales_data
WHERE order_id = 1008
ORDER BY row_id;

SELECT
    row_id,
    order_id,
    product_id,
    product_name,
    DATE_FORMAT(shipping_date, '%Y-%m-%d') AS shipping_date
FROM sales_data
WHERE order_id = 1008
ORDER BY row_id;



SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_order_lines,
    COUNT(DISTINCT order_id, product_id) AS unique_order_product_pairs
FROM sales_data;
SELECT
    order_id,
    product_id,
    product_name,
    COUNT(*) AS occurrences,
    SUM(quantity) AS combined_quantity,
    COUNT(DISTINCT shipping_date) AS shipping_date_count
FROM sales_data
GROUP BY
    order_id,
    product_id,
    product_name
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;

