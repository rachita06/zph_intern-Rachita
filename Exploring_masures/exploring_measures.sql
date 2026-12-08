SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

//exploring measures

--forquantity
SELECT
    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    AVG(quantity) AS average_quantity,
    SUM(quantity) AS total_quantity
FROM sales_data;

//for discount

SELECT
    MIN(discount_pct) AS minimum_discount,
    MAX(discount_pct) AS maximum_discount,
    AVG(discount_pct) AS average_discount
FROM sales_data;

//for totalamount
SELECT
    MIN(discount_pct) AS minimum_discount,
    MAX(discount_pct) AS maximum_discount,
    AVG(discount_pct) AS average_discount
FROM sales_data;
//for product category
SELECT
    product_category,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue,
    AVG(unit_price) AS average_price
FROM sales_data
GROUP BY product_category;

