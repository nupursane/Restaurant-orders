select * from order_details;

#Date range in the table
select max(order_date), min(order_date)
from order_details;

#Number of orders made
select count(distinct order_id)
from order_details;

#Items ordered
select count(item_id)
from order_details;

#Order having the most number of items
select order_id, count(item_id)
from order_details
group by order_id
order by count(item_id) desc;

#orders having more than 12 items
with master as (select order_id, count(item_id) as items_count
from order_details
group by order_id
order by count(item_id) desc)
select count(order_id) 
from master
where items_count>12;