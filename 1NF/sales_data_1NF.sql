describe sales_data;

SELECT  * from sales_data;

drop table sales_data_1NFA;


CREATE TABLE sales_data_1NF (
    row_id BIGINT DEFAULT NULL,
    order_id BIGINT DEFAULT NULL,
    order_date TEXT,
    customer_id BIGINT DEFAULT NULL,
    customer_name TEXT,
    customer_email TEXT,
    customer_phone TEXT,
    customer_city TEXT,
    customer_state TEXT,
    customer_country TEXT,
    product_id BIGINT DEFAULT NULL,
    product_name TEXT,
    product_category TEXT,
    unit_price DOUBLE DEFAULT NULL,
    supplier_id BIGINT DEFAULT NULL,
    supplier_name TEXT,
    supplier_country TEXT,
    employee_id BIGINT DEFAULT NULL,
    employee_name TEXT,
    employee_dept TEXT,
    quantity BIGINT DEFAULT NULL,
    discount_pct BIGINT DEFAULT NULL,
    total_amount DOUBLE DEFAULT NULL,
    payment_method TEXT,
    order_status TEXT,
    shipping_date TEXT
);
SELECT * FROM sales_data_1NF;

-- load data from existing sales_data to sales_data_1NFA

INSERT
	INTO
	sales_data_1NF (
    row_id,
	order_id,
	order_date,
	customer_id,
	customer_name,
	customer_email,
	customer_phone,
	customer_city,
	customer_state,
	customer_country,
	product_id,
	product_name,
	product_category,
	unit_price,
	supplier_id,
	supplier_name,
	supplier_country,
	employee_id,
	employee_name,
	employee_dept,
	quantity,
	discount_pct,
	total_amount,
	payment_method,
	order_status,
	shipping_date
)
SELECT
	row_id,
	order_id,
	order_date,
	customer_id,
	customer_name,
	customer_email,
	customer_phone,
	customer_city,
	customer_state,
	customer_country,
	product_id,
	product_name,
	product_category,
	unit_price,
	supplier_id,
	supplier_name,
	supplier_country,
	employee_id,
	employee_name,
	employee_dept,
	quantity,
	discount_pct,
	total_amount,
	payment_method,
	order_status,
	shipping_date
FROM
	sales_data;

