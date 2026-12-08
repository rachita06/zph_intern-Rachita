SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data where order_id = '1006'

-- reducing traansative dependency and must be in 1NF
-- in sales_data we have order_id-> order_date,order_status,shipping_date
-- in sales_data we have product_id-> product_name, product_ category, unit_price likewise----
-- in sales_data we have customer_id-> customer_name, customer_email,likewise....
DROP TABLE Customers;

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    customer_name TEXT,
    customer_email TEXT,
    customer_phone TEXT,
    customer_city TEXT,
    customer_state TEXT,
    customer_country TEXT
);


CREATE TABLE employees (
    employee_id BIGINT PRIMARY KEY,
    employee_name TEXT,
    employee_dept TEXT
);

CREATE TABLE suppliers (
    supplier_id BIGINT PRIMARY KEY,
    supplier_name TEXT,
    supplier_country TEXT
);


CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name TEXT,
    product_category TEXT,
    unit_price DOUBLE,
    supplier_id BIGINT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    order_date TEXT,
    customer_id BIGINT,
    employee_id BIGINT,
    payment_method TEXT,
    order_status TEXT,
    shipping_date TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);




DROP table order_tems

CREATE TABLE order_items(
    row_id BIGINT PRIMARY KEY,
    order_id BIGINT,
    product_id BIGINT,
    quantity BIGINT,
    discount_pct BIGINT,
    total_amount DOUBLE,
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
    order_status,
    shipping_date
)
SELECT DISTINCT
    order_id,
    order_date,
    customer_id,
    employee_id,
    payment_method,
    order_status,
    shipping_date
FROM sales_data;


