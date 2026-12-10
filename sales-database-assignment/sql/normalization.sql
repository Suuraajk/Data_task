SELECT COUNT(*) FROM sales_data_1nf;
SELECT COUNT(*) FROM sales_data;
SELECT * FROM sales_data_1nf LIMIT 5;

SELECT row_id, order_id, customer_name, customer_email, product_name, quantity
FROM sales_data_1nf
WHERE order_id = 1002;

SELECT product_id, product_name, unit_price, COUNT(*) AS times_repeated
FROM sales_data_1nf
GROUP BY product_id, product_name, unit_price
ORDER BY times_repeated DESC
LIMIT 5;

CREATE TABLE products_2nf (
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
product_category VARCHAR(50),
unit_price DECIMAL(10,2) NOT NULL,
supplier_id INT NOT NULL,
supplier_name VARCHAR(150),
supplier_country VARCHAR(100)
);
INSERT INTO products_2nf 
SELECT DISTINCT product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country 
FROM sales_data_1nf;

SELECT COUNT(*) FROM products_2nf;
SELECT * FROM products_2nf LIMIT 5

CREATE TABLE orders_2nf (
order_id INT PRIMARY KEY,
order_date DATE NOT NULL,
customer_id INT NOT NULL,
customer_name VARCHAR(100),
customer_email VARCHAR(150),
customer_phone VARCHAR(40),
customer_city VARCHAR(100),
customer_state VARCHAR(100),
customer_country VARCHAR(100),
employee_id INT NOT NULL,
employee_name VARCHAR(100),
employee_dept VARCHAR(50),
payment_method VARCHAR(30),
order_status VARCHAR(20)
);
INSERT INTO orders_2nf
SELECT DISTINCT order_id, order_date, customer_id, customer_name, customer_email,
customer_phone, customer_city, customer_state, customer_country,
employee_id, employee_name, employee_dept, payment_method, order_status
FROM sales_data_1nf;

SELECT COUNT(*) FROM orders_2nf
SELECT * FROM orders_2nf WHERE order_id = 1002

CREATE TABLE order_items_2nf (
row_id        INT PRIMARY KEY,
order_id      INT NOT NULL,
product_id    INT NOT NULL,
quantity      INT NOT NULL,
discount_pct  DECIMAL(5,2) NOT NULL DEFAULT 0,
total_amount  DECIMAL(12,2) NOT NULL,
shipping_date DATE NULL,
FOREIGN KEY (order_id)   REFERENCES orders_2nf(order_id),
FOREIGN KEY (product_id) REFERENCES products_2nf(product_id)
);
INSERT INTO order_items_2nf
SELECT row_id, order_id, product_id, quantity, discount_pct, total_amount, shipping_date
FROM sales_data_1nf;

SELECT COUNT(*) FROM order_items_2nf

SELECT (SELECT SUM(total_amount) FROM sales_data_1nf)  AS original_total,
(SELECT SUM(total_amount) FROM order_items_2nf) AS new_total;

SELECT oi.row_id, o.order_id, o.customer_name, p.product_name, oi.quantity, oi.total_amount
FROM order_items_2nf oi
JOIN orders_2nf   o ON o.order_id   = oi.order_id
JOIN products_2nf p ON p.product_id = oi.product_id
WHERE o.order_id = 1002;

CREATE TABLE customers (
customer_id      INT PRIMARY KEY,
customer_name    VARCHAR(100) NOT NULL,
customer_email   VARCHAR(150),
customer_phone   VARCHAR(40),
customer_city    VARCHAR(100),
customer_state   VARCHAR(100),
customer_country VARCHAR(100)
);

INSERT INTO customers
SELECT DISTINCT customer_id, customer_name, customer_email, customer_phone,
customer_city, customer_state, customer_country
FROM orders_2nf;

SELECT COUNT(*) FROM customers;

CREATE TABLE customers (
customer_id      INT PRIMARY KEY,
customer_name    VARCHAR(100) NOT NULL,
customer_email   VARCHAR(150),
customer_phone   VARCHAR(40),
customer_city    VARCHAR(100),
customer_state   VARCHAR(100),
customer_country VARCHAR(100)
);

INSERT INTO customers
SELECT DISTINCT customer_id, customer_name, customer_email, customer_phone,
customer_city, customer_state, customer_country
FROM orders_2nf;

SELECT COUNT(*) FROM customers;

CREATE TABLE suppliers (
supplier_id      INT PRIMARY KEY,
supplier_name    VARCHAR(150) NOT NULL,
supplier_country VARCHAR(100)
);

INSERT INTO suppliers
SELECT DISTINCT supplier_id, supplier_name, supplier_country
FROM products_2nf;

SELECT COUNT(*) FROM suppliers;

CREATE TABLE categories (
category_id   INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO categories (category_name)
SELECT DISTINCT product_category FROM products_2nf;

CREATE TABLE departments (
department_id   INT AUTO_INCREMENT PRIMARY KEY,
department_name VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO departments (department_name)
SELECT DISTINCT employee_dept FROM orders_2nf;

CREATE TABLE payment_methods (
payment_method_id INT AUTO_INCREMENT PRIMARY KEY,
method_name       VARCHAR(30) NOT NULL UNIQUE
);
INSERT INTO payment_methods (method_name)
SELECT DISTINCT payment_method FROM orders_2nf;

CREATE TABLE order_statuses (
status_id   INT AUTO_INCREMENT PRIMARY KEY,
status_name VARCHAR(20) NOT NULL UNIQUE
);
INSERT INTO order_statuses (status_name)
SELECT DISTINCT order_status FROM orders_2nf;

SELECT COUNT(*) FROM categories
SELECT COUNT(*) FROM departments
SELECT COUNT(*) FROM payment_methods
SELECT COUNT(*) FROM order_statuses 


CREATE TABLE employees (
employee_id   INT PRIMARY KEY,
employee_name VARCHAR(100) NOT NULL,
department_id INT NOT NULL,
FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO employees
SELECT DISTINCT o.employee_id, o.employee_name, d.department_id
FROM orders_2nf o
JOIN departments d ON d.department_name = o.employee_dept;

SELECT COUNT(*) FROM employees

CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category_id INT NOT NULL,
unit_price DECIMAL(10,2) NOT NULL,
supplier_id INT NOT NULL,
FOREIGN KEY (category_id) REFERENCES categories(category_id),
FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
INSERT INTO products
SELECT p.product_id, p.product_name, c.category_id, p.unit_price, p.supplier_id
FROM products_2nf p
JOIN categories c ON c.category_name = p.product_category;

SELECT COUNT(*) FROM products

CREATE TABLE orders (
order_id          INT PRIMARY KEY,
order_date        DATE NOT NULL,
customer_id       INT NOT NULL,
employee_id       INT NOT NULL,
payment_method_id INT NOT NULL,
status_id         INT NOT NULL,
FOREIGN KEY (customer_id)       REFERENCES customers(customer_id),
FOREIGN KEY (employee_id)       REFERENCES employees(employee_id),
FOREIGN KEY (payment_method_id) REFERENCES payment_methods(payment_method_id),
FOREIGN KEY (status_id)         REFERENCES order_statuses(status_id)
);

INSERT INTO orders
SELECT o.order_id, o.order_date, o.customer_id, o.employee_id,
pm.payment_method_id, s.status_id
FROM orders_2nf o
JOIN payment_methods pm ON pm.method_name = o.payment_method
JOIN order_statuses  s  ON s.status_name  = o.order_status;

SELECT COUNT(*) FROM orders;   
 
CREATE TABLE order_items (
row_id        INT PRIMARY KEY,
order_id      INT NOT NULL,
product_id    INT NOT NULL,
quantity      INT NOT NULL,
discount_pct  DECIMAL(5,2) NOT NULL DEFAULT 0,
total_amount  DECIMAL(12,2) NOT NULL,
shipping_date DATE NULL,
FOREIGN KEY (order_id)   REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items
SELECT row_id, order_id, product_id, quantity, discount_pct, total_amount, shipping_date
FROM order_items_2nf;

SELECT COUNT(*) FROM order_items;   

SELECT (SELECT SUM(total_amount) FROM sales_data)  AS original_total,
(SELECT SUM(total_amount) FROM order_items) AS new_total;

 