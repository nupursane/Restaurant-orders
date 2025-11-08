![Free  Meal, Waiter Background Images, Restaurant Photo Background PNG and Vectors](https://github.com/user-attachments/assets/84fff4a5-6847-4151-8229-dc8818ec6573)

A quarter's worth of orders from a fictitious restaurant serving international cuisine, including the date and time of each order, the items ordered, and additional details on the type, name and price of the items. Below is my exploration and analysis of the dataset -

# MENU ITEMS EXPLORATION
select * from restaurant_db.menu_items;

**Number of items on the menu**
select count(distinct item_name) as no_of_items_on_the_menu
from restaurant_db.menu_items;

**Most expensive items**
with master as (
select *,dense_rank() over(order by price desc) as price_rank
from restaurant_db.menu_items)

select item_name, price as most_expensive_item
from master
where price_rank =1;

**Least expensive items**
with master as (
select *,dense_rank() over(order by price asc) as price_rank
from restaurant_db.menu_items)

select item_name, price as least_expensive_item
from master
where price_rank =1;

**Italian dishes on the menu**
select count(item_name)
from restaurant_db.menu_items
where category = 'Italian';

**Least expensive italian dishes**
with master as (
select *,dense_rank() over(order by price asc) as price_rank
from restaurant_db.menu_items
where category = 'Italian')

select item_name, price as least_expensive_item
from master
where price_rank =1;

**Most expensive Italian dishes**
with master as (
select *,dense_rank() over(order by price desc) as price_rank
from restaurant_db.menu_items
where category='Italian')

select item_name, price as most_expensive_item
from master
where price_rank =1;

**Number of items in each category**
select category, count(distinct item_name)
from restaurant_db.menu_items
group by category
order by count(distinct item_name) desc;

**Average dish price within each category**
select category, round(avg(price),2)
from restaurant_db.menu_items
group by category

# ORDERS EXPLORATION
select * from order_details;

**Date range in the table**
select max(order_date), min(order_date)
from order_details;

**Number of orders made**
select count(distinct order_id)
from order_details;

**Items ordered**
select count(item_id)
from order_details;

**Order having the most number of items**
select order_id, count(item_id)
from order_details
group by order_id
order by count(item_id) desc;

**orders having more than 12 items**
with master as (select order_id, count(item_id) as items_count
from order_details
group by order_id
order by count(item_id) desc)
select count(order_id) 
from master
where items_count>12;

# CUSTOMER BEHAVIOUR ANALYSIS
with master as(
select * from menu_items
left join order_details
on menu_items.menu_item_id = order_details.item_id)

**Least ordered items and their category**
select item_id, item_name, category, count(order_id)
from master 
group by 1,2,3
order by count(order_id) asc;

**Most ordered items and their category**
select item_id, item_name, category, count(order_id)
from master 
group by 1,2,3
order by count(order_id) desc;

**Top 5 orders that spent the most money**
select order_id, sum(price) 
from master
group by order_id
order by sum(price) desc
limit 5;

**What insights can be gathered from highest spend order**
select * from master where order_id = 440;
select count(item_id) from master where order_id = 440;

**This order was ordered on 1/8/2023 and for 14 items**
select distinct(item_name) from master where order_id = 440;

select category, count(distinct item_id) 
from master 
where order_id = 440
group by category
order by count(distinct item_id) desc;
**Italian items were ordered the most**









