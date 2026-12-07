SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;




//Identifying dimension and measure in the dataset

SELECT DISTINCT row_id
FROM sales_data;


SELECT DISTINCT order_id
FROM sales_data;

SELECT DISTINCT  order_date
FROM sales_data;

SELECT DISTINCT customer_id
FROM sales_data;

SELECT DISTINCT customer_name
FROM sales_data;

SELECT DISTINCT customer_email, customer_phone,customer_city,customer_state,customer_country
FROM sales_data;

SELECT DISTINCT product_id, product_name,product_category ,unit_price
FROM sales_data;

SELECT DISTINCT supplier_id, supplier_name,supplier_country
FROM sales_data;

SELECT DISTINCT employee_id, employee_dept
FROM sales_data;

 SELECT DISTINCT quantity, discount_pct, total_amount
 FROM sales_data;
 
  SELECT DISTINCT payment_method ,employee_dept
  
  FROM sales_data;
  DESCRIBE sales_data;
  
  
  
  






























