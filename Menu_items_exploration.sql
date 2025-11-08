select * from restaurant_db.menu_items;

#Number of items on the menu
select count(distinct item_name) as no_of_items_on_the_menu
from restaurant_db.menu_items;

#Most expensive items
with master as (
select *,dense_rank() over(order by price desc) as price_rank
from restaurant_db.menu_items)

select item_name, price as most_expensive_item
from master
where price_rank =1;

#Least expensive items
with master as (
select *,dense_rank() over(order by price asc) as price_rank
from restaurant_db.menu_items)

select item_name, price as least_expensive_item
from master
where price_rank =1;

#Italian dishes on the menu
select count(item_name)
from restaurant_db.menu_items
where category = 'Italian';

#Least expensive italian dishes
with master as (
select *,dense_rank() over(order by price asc) as price_rank
from restaurant_db.menu_items
where category = 'Italian')

select item_name, price as least_expensive_item
from master
where price_rank =1;

#Most expensive Italian dishes
with master as (
select *,dense_rank() over(order by price desc) as price_rank
from restaurant_db.menu_items
where category='Italian')

select item_name, price as most_expensive_item
from master
where price_rank =1;

#Number of items in each category
select category, count(distinct item_name)
from restaurant_db.menu_items
group by category
order by count(distinct item_name) desc;

#Average dish price within each category
select category, round(avg(price),2)
from restaurant_db.menu_items
group by category*/





