SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

-- to find null valuse in measures
SELECT *
FROM sales_data
WHERE unit_price IS NULL
OR quantity IS NULL
OR discount_pct IS NULL
OR total_amount IS NULL;

-- finding total sales by product category
      SELECT
    product_category,
    SUM(total_amount) AS total_sales
FROM sales_data
GROUP BY product_category
ORDER BY total_sales DESC;


--finding avg disount--
    SELECT
    product_category,
    AVG(discount_pct) AS average_discount
FROM sales_data
GROUP BY product_category;

find highest and lowest order amt
SELECT
    MAX(total_amount) AS highest_order_amount,
    MIN(total_amount) AS lowest_order_amount
FROM sales_data;





