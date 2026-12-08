SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

//magnitude analysis

SELECT COUNT(*) AS total_records
FROM sales_data;

//total order analysis
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM sales_data;

//total customers_analysis
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM sales_data;

SELECT COUNT(DISTINCT product_id) AS total_products
FROM sales_data;


SELECT
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_amount,
    MIN(total_amount) AS minimum_amount,
    MAX(total_amount) AS maximum_amount
FROM sales_data;

// customer spent  
SELECT 
customer_id,
customer_name,
sum(total_amount) AS total_spent
FROM sales_data 
GROUP BY customer_id, customer_name 
ORDER BY total_spent DESC 
LIMIT 10;