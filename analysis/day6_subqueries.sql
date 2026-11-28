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