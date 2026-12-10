SELECT COUNT(*) AS total_rows FROM sales_data;

DESCRIBE sales_data;

SELECT * FROM sales_data LIMIT 10;

SELECT 
MIN(order_date) AS first_date_order,
MAX(order_date) AS last_date_order,
DATEDIFF(MAX(order_date),MIN(order_date)) AS date_range_days
FROM sales_data;

SELECT COUNT(*) AS total_rows,
SUM(customer_name IS NULL) AS missing_customernames,
SUM(customer_email IS NULL) AS missing_customeremails,
SUM(customer_phone IS NULL) AS missing_customerphones,
SUM(order_date IS NULL) AS missing_orderdates,
SUM(product_name IS NULL) AS missing_productname,
SUM(shipping_date IS NULL) AS missing_shippingdates
FROM sales_data;

SELECT row_id, COUNT(*) AS occurrrences
FROM sales_data GROUP BY row_id 
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*) AS occurences
FROM sales_data GROUP BY order_id HAVING COUNT(*) > 1;

SELECT 
COUNT(DISTINCT customer_id) AS uniq_customers,
COUNT(DISTINCT product_id) AS uniq_products,
COUNT(DISTINCT supplier_id) AS uniq_suppliers,
COUNT(DISTINCT employee_id) AS uniq_employees,
COUNT(DISTINCT order_id) AS uniq_orders
FROM sales_data;

SELECT COUNT(*) AS total_records,
SUM(quantity) AS total_quantity_sold,
SUM(total_amount) AS total_sale,
AVG(total_amount) AS average_sale,
MIN(total_amount) AS minimun_sale,
MAX(total_amount) AS maximun_sale
FROM sales_data;

SELECT product_category,COUNT(*) AS Total_records,
SUM(quantity) AS total_quantity,
SUM(total_amount) AS total_sales
FROM sales_data 
GROUP BY product_category 
ORDER BY total_sales DESC;

SELECT customer_city, COUNT(*) AS total_records,
SUM(total_amount) AS total_sales
FROM sales_data 
GROUP BY customer_city 
ORDER BY total_sales DESC;

SELECT order_status, COUNT(DISTINCT order_id) AS total_orders,
SUM(total_amount) AS total_sales
FROM sales_data GROUP BY order_status 
ORDER BY total_orders DESC;

SELECT payment_method, COUNT(DISTINCT order_id) AS total_orders,
SUM(total_amount) AS total_sales
FROM sales_data sd GROUP BY payment_method 
ORDER BY total_sales DESC;

SELECT customer_id,customer_name,
COUNT(DISTINCT order_id) AS total_orders,
SUM(total_amount) AS total_spent
FROM sales_data
GROUP BY customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 10;

SELECT
product_id,
product_name,
SUM(quantity) AS total_quantity_sold,
SUM(total_amount) AS total_sales
FROM sales_data
GROUP BY product_id, product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

SELECT
employee_id,
employee_name,
COUNT(DISTINCT order_id) AS total_orders,
SUM(total_amount) AS total_sales
FROM sales_data
GROUP BY employee_id, employee_name
ORDER BY total_sales DESC;

SELECT
supplier_id,
supplier_name,
COUNT(DISTINCT product_id) AS total_products,
SUM(total_amount) AS total_sales
FROM sales_data
GROUP BY supplier_id, supplier_name
ORDER BY total_sales DESC;

SELECT * FROM sales_data 
WHERE quantity IS NULL OR quantity <= 0;

SELECT *
FROM sales_data
WHERE unit_price IS NULL OR unit_price < 0;

SELECT *
FROM sales_data
WHERE discount_pct < 0 OR discount_pct > 100;












