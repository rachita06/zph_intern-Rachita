SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

CREATE TABLE orders_2nf(
    order_id BIGINT PRIMARY KEY,
    order_date TEXT,
    customer_id BIGINT,
    customer_name TEXT,
    customer_email TEXT,
    customer_phone TEXT,
    customer_city TEXT,
    customer_state TEXT,
    customer_country TEXT,
    employee_id BIGINT,
    employee_name TEXT,
    employee_dept TEXT,
    payment_method TEXT,
    order_status TEXT
);

CREATE TABLE products_2nf (
    product_id BIGINT PRIMARY KEY,
    product_name TEXT,
    product_category TEXT,
    unit_price BIGINT,
    supplier_id BIGINT,
    supplier_name TEXT,
    supplier_country TEXT
);

CREATE TABLE order_items_2nf (
    row_id BIGINT PRIMARY KEY,
    order_id BIGINT,
    product_id BIGINT,
    quantity BIGINT,
    discount_pct BIGINT,
    total_amount BIGINT,
  shipping_date TEXT
);

INSERT INTO orders_2nf
SELECT DISTINCT
    order_id, order_date,
    customer_id, customer_name, customer_email,
    customer_phone, customer_city, customer_state,
    customer_country, employee_id, employee_name,
    employee_dept, payment_method, order_status
FROM sales_data;

SELECT * FROM orders_2nf;

INSERT INTO products_2nf
SELECT DISTINCT
    product_id, product_name, product_category,
    unit_price, supplier_id, supplier_name,
    supplier_country
FROM sales_data;
 SELECT * FROM products_2nf;

INSERT INTO order_items_2nf
SELECT
    row_id, order_id, product_id,
    quantity, discount_pct, total_amount, shipping_date
FROM sales_data;

SELECT * FROM order_items_2nf


