SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data
WHERE order_id = '1006';


-- 3nf 

-- reducing traansative dependency and must be in 2NF
-- in sales_data we have order_id-> order_date,order_status,shipping_date
-- in sales_data we have product_id-> product_name, product_ category, unit_price likewise----
-- in sales_data we have customer_id-> customer_name, customer_email,likewise....

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_country VARCHAR(100)
);



CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    employee_dept VARCHAR(50)
);

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(50)
);


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    unit_price DECIMAL(10,2),
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);


CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    order_date DATE,
    customer_id BIGINT,
    employee_id INT,
    payment_method VARCHAR(30),
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE order_items (
    row_id BIGINT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    discount_pct DECIMAL(5,2),
    total_amount DECIMAL(10,2),
    shipping_date DATE NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


show tables;

-- insert data to customer by copying from sales_data
INSERT INTO customers (
    customer_id,
    customer_name,
    customer_email,
    customer_phone,
    customer_city,
    customer_state,
    customer_country
)
SELECT DISTINCT
    customer_id,
    customer_name,
    customer_email,
    customer_phone,
    customer_city,
    customer_state,
    customer_country
FROM sales_data;


-- insert data to employees by copying from sales_data

INSERT INTO employees (
    employee_id,
    employee_name,
    employee_dept
)
SELECT DISTINCT
    employee_id,
    employee_name,
    employee_dept
FROM sales_data;




-- insert data to employees by copying from sales_data
INSERT INTO suppliers (
    supplier_id,
    supplier_name,
    supplier_country
)
SELECT DISTINCT
    supplier_id,
    supplier_name,
    supplier_country
FROM sales_data;


-- insert data to products by copying from sales_data

INSERT INTO products (
    product_id,
    product_name,
    product_category,
    unit_price,
    supplier_id
)
SELECT DISTINCT
    product_id,
    product_name,
    product_category,
    unit_price,
    supplier_id
FROM sales_data;


-- insert sales_data in order table
INSERT INTO orders (
    order_id,
    order_date,
    customer_id,
    employee_id,
    payment_method,
    order_status
)
SELECT DISTINCT
    order_id,
    order_date,
    customer_id,
    employee_id,
    payment_method,
    order_status
FROM sales_data;


INSERT INTO order_items (
    row_id,
    order_id,
    product_id,
    quantity,
    discount_pct,
    total_amount,
    shipping_date
)
SELECT DISTINCT
    row_id,
    order_id,
    product_id,
    quantity,
    discount_pct,
    total_amount,
    shipping_date
FROM sales_data;



-- to see customers data--
SELECT * FROM customers;

SELECT *
FROM customers
WHERE customer_country = 'Iran';

SELECT customer_name , customer_id
From customers 
Where customer_country = 'Poland';

--to see suppliers data--
SELECT * FROM suppliers;

SELECT * FROM employees;

SELECT * FROM products;



SELECT * FROM orders;

SELECT * FROM order_items;


//check whether duplicate primary key is there or not
SELECT row_id, COUNT(*) as duplicate_rowid_count
FROM sales_data_1NF
GROUP BY row_id
HAVING COUNT(*) > 1;



