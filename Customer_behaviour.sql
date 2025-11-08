#Analyze the customer behaviour

with master as(
select * from menu_items
left join order_details
on menu_items.menu_item_id = order_details.item_id)

#Least ordered items and their category
select item_id, item_name, category, count(order_id)
from master 
group by 1,2,3
order by count(order_id) asc;

#Least ordered items and their category
select item_id, item_name, category, count(order_id)
from master 
group by 1,2,3
order by count(order_id) desc;

#Top 5 orders that spent the most money
select order_id, sum(price) 
from master
group by order_id
order by sum(price) desc
limit 5;

#What insights can be gathered from highest spend order
select * from master where order_id = 440;
select count(item_id) from master where order_id = 440;
# This order was ordered on 1/8/2023 and for 14 items
select distinct(item_name) from master where order_id = 440;
select category, count(distinct item_id) 
from master 
where order_id = 440
group by category
order by count(distinct item_id) desc;
# Italian items were ordered the most


