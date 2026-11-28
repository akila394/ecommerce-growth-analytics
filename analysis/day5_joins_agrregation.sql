-- Find the total number of delivered orders for each customer state.
select c.customer_state, count(o.order_id) as total_orders
from raw.orders as o
join raw.customers as c
	on o.customer_id = c.customer_id
where o.order_status = 'delivered'
group by c.customer_state
order by total_orders desc;

-- Find the total sales value for delivered orders in each customer state.
select c.customer_state, sum(oi.price) as total_sales
from raw.orders as o
join raw.customers as c
	on o.customer_id = c.customer_id
join raw.order_items as oi
	on o.order_id = oi.order_id
where o.order_status = 'delivered'
group by c.customer_state
order by total_sales desc

-- Find the average order-item price for delivered orders in each customer state, sorted from highest to lowest average price.
select 
	c.customer_state, 
	avg(oi.price) as average_order_item_price
from raw.orders as o
join raw.order_items as oi
	on o.order_id = oi.order_id
join raw.customers as c
	on o.customer_id = c.customer_id
where o.order_status = 'delivered'
group by c.customer_state
order by average_order_item_price desc

-- Find customers who have never placed an order.
select c.customer_id,
	c.customer_state,
	c.customer_city,
	COUNT(*) AS customers_without_orders
from raw.customers as c
left join raw. orders as o
	on c.customer_id = o.customer_id
where o.order_id is null
order by c.customer_id asc

-- Identify the number of delivered orders in each customer state where the order has no corresponding records in the raw.order_items table.
select c.customer_state, COUNT(o.order_id) AS order_count
from raw.orders as o
join raw.customers as c
	on o.customer_id = c.customer_id
left join raw.order_items as oi
	on o.order_id = oi.order_id
where o.order_status = 'delivered'
and oi.order_id is null
group by c.customer_state


-- Identify the number of orders in each order status where the
-- order_purchase_timestamp is later than the order_delivered_customer_date.

select o.order_status, count(*) as violation_count
from raw.orders as o
where o.order_purchase_timestamp > order_delivered_customer_date
group by o.order_status

-- Identify the number of delivered orders in each customer
-- state where the order_delivered_customer_date is NULL.

select c.customer_state , count(*) as orders_with_no_delivered_date
from raw.orders as o
join raw.customers as c
	on o.customer_id = c.customer_id
where o.order_delivered_customer_date is null
and o.order_status = 'delivered'
group by c.customer_state
order by c.customer_state desc