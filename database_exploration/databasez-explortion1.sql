SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

-- to see total_record in sales_data
SELECT COUNT(*) AS total_records
FROM sales_data;

to check table  storage information
SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS,
    DATA_LENGTH,
    CREATE_TIME
FROM information_schema.tables
WHERE TABLE_SCHEMA = 'Zakipoint_db';