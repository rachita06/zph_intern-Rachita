SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;
SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

CREATE TABLE orders_2nf(
    order_id BIGINT PRIMARY KEY,
    order_date DATE,
    customer_id BIGINT,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_country VARCHAR(100),
    employee_id BIGINT,
    employee_name VARCHAR(100),
    employee_dept VARCHAR(50),
    payment_method VARCHAR(30),
    order_status VARCHAR(20)
);


CREATE TABLE products_2nf (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    unit_price DECIMAL(10,2),
    supplier_id BIGINT,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(50)
);


CREATE TABLE order_items_2nf (
    row_id BIGINT PRIMARY KEY,
    order_id BIGINT,
    product_id BIGINT,
    quantity INT,
    discount_pct DECIMAL(5,2),
    total_amount DECIMAL(10,2),
    shipping_date DATE
);

INSERT INTO orders_2nf
SELECT DISTINCT
    order_id, order_date,
    customer_id, customer_name, customer_email,
    customer_phone, customer_city, customer_state,
    customer_country, employee_id, employee_name,
    employee_dept, payment_method, order_status
FROM sales_data;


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

SELECT * FROM order_items_2nf;