-- Identify all order items where the price is greater than
-- the average price of all order items using a subquery

select oi.order_id, oi.product_id, oi.price
from raw.order_items as oi

select oi.order_id, oi.product_id, oi.price
from raw.order_items as oi
where oi.price > (
		select avg(price)
	  	from raw.order_items
)
limit 50

-- Identify the number of order items for each product_id
-- where the price is greater than the overall average
-- price of all order items.

select oi.product_id, count(order_item_id) as above_average_item_count
from raw.order_items as oi
where oi.price > (
	select avg(price)
	from raw.order_items
)
group by product_id

-- Identify all customers who have at least one cancelled
-- order using a subquery with the IN operator.

select *
from raw.customers
where customer_id in (
	select customer_id
	from raw.orders 
	where order_status = 'canceled'
)

-- Identify all delivered orders that contain at least one
-- order item with a price of zero or less using a subquery
-- with the IN operator.

select *
from raw.orders
where order_id in(
	select order_id 
	from raw.order_items
	where price <=0
)
and order_status ='delivered'

