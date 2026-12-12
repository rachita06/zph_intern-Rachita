SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

//filtering data using sql query
select DISTINCT order_status from orders
order by 1

//let's see the data whose status is complete 
select *from orders
where order_status = 'Closed'

//let's see the data whose order_status is pending
select * from orders
where order_status = 'Pending'

//let's see the data whose order_status is closed
select * from orders
where order_status = 'Returned'

//
select * from orders
where order_status in ('Pending' , 'Returned')


//total aggregation using sql query
select count(*) from orders;

select count(*) from order_items;

select count(DISTINCT order_status) from orders;

select count(DISTINCT order_date) from orders;

select * from order_items;

//to see the total revenue related to order_id 1,006

select sum(total_amount)
from order_items
where order_id = 1006;

//to see the total revenue related to order_id 1,005
select sum(total_amount)
from order_items
where order_id = 1005;

//group by aggregation using sql query
select * from orders;

//here group by order_status and order by order_count
select order_status, count(*) as order_count
from orders
group by 1
order by 2 desc;

//here i select order_date and count as order count and group by order_date and order by order_count in descending order
select order_date, count(*) as order_count
from orders
group by 1
order by 2 desc;

select * from order_items;

select order_id,
round(SUM(total_amount),2) as order_revenue
from order_items
group by 1
order by 1;

//order of execution in sql query
select order_id, count(*) as order_count
from orders
where order_status in ('Complete' , 'pending')
group by order_id
order by 2 desc;

//joins
select * from orders
select * from order_items

//in both table order_id is same
//inner join

select * from orders 
 inner join order_items 
on orders.order_id = order_items.order_id


-- selecting order_date, shipping_date, total_amount from orders and order_items and  inner join the table orders and order_items
select orders.order_date,
order_items.shipping_date,
order_items.total_amount
from orders
inner join order_items
on orders.order_id = order_items.order_id
limit 10;

select count(distinct order_id) from orders;

select count(distinct order_items.order_id) from order_items;


//left outer joins

select orders.order_date,
order_items.shipping_date,
order_items.total_amount
from orders
left outer join order_items
on orders.order_id = order_items.order_id

order by 1;

//left outer joins additional condition

select orders.order_date,
order_items.product_id,
round(sum(order_items.total_amount),2) as order_revenue
from orders
left outer join order_items
on orders.order_id = order_items.order_id
where orders.order_status in ('Complete','Pending')
group by 1 ,2
order by 1, 3 desc;



--views--
create or replace view order_details_v
as
SELECT
    o.*,
    oi.product_id,
    oi.total_amount
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id;

select * from order_details_v

select * from order_details_v where order_id = 1001;

----

select * 
from products as p
left outer join order_details_v as odv
on p.product_id = odv.product_id;

