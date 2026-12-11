SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

-- FIRST NORMALIZATION
CREATE TABLE sales_data_1NF(
   row_id INT PRIMARY KEY,
    order_id BIGINT,
    
    order_date DATE,
    customer_id BIGINT,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state   VARCHAR(50),
     customer_country VARCHAR(100),
    product_id BIGINT,
    product_name VARCHAR(100),
    product_category  VARCHAR(50),
    unit_price DECIMAL,
    supplier_id BIGINT,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(100),
    employee_id BIGINT,
    employee_name VARCHAR(100),
    employee_dept  VARCHAR(50),
    quantity INT,
    discount_pct DECIMAL(5,2),
    total_amount DECIMAL(5,2),
    payment_method VARCHAR(30),
    order_status VARCHAR(20),
    shipping_date DATE NULL
    
    );

    
INSERT INTO sales_data_1NF
SELECT *
FROM sales_data;

SELECT * FROM sales_data_1NF;
