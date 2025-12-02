create database supa_mkt;
use supa_mkt;
select *
from product;
select *
from orders;
alter table supa_mkt.order
rename to orders;
alter table orders
add day_name varchar (20);
alter table orders
add month_name varchar (20);
set SQL_SAFE_UPDATES = 0;
Update orders
set day_name = dayname(order_date);
Update orders
set month_name = monthname(order_date);
select min(order_time)
from orders;
alter table orders
add time_of_day varchar(20);
update orders
set time_of_day =
case
when order_time between "11:00:00" and "11:59:59" then "morning"
when order_time between "12:00:00" and "15:59:59" then  "afternoon"
when order_time between "16:00:00" and "23:00:00" then "evening"
end;
select *
from product;
select *
from orders;
#list all ordered items and their price.
select od.order_id, pd.item_name, pd.price
from orders od inner join product pd
on od.item_id = pd.menu_item_id;
#what is the total revenue generated par item.
select pd.item_name, count(od.order_id) * pd.price as total_revenue
from orders od inner join product pd
on od.item_id = pd.menu_item_id
group by pd.item_name, pd.price
order by total_revenue desc
limit 5;
#find items that were ordered more than 50 times
select pd.item_name, count(od.order_id) as number_of_orders
from orders od inner join product pd
on od.item_id = pd.menu_item_id
group by pd.item_name
having number_of_orders > 50;
select pd.item_name, count(od.order_id) as Total_number_of_orders
from orders od inner join product pd
on od.item_id = pd.menu_item_id
group by pd.item_name;
select pd.category, od.order_id, od.day_name, od.time_of_day 
from orders od left join product pd
on od.item_id = pd.menu_item_id;
select pd.item_name, max(od.order_date) as last_time_order
from orders od right join product pd
on od.item_id = pd.menu_item_id
group by pd.item_name
order by last_time_order desc;
select pd.menu_item_id, pd.item_name
from orders od right join product pd
on od.item_id = pd.menu_item_id
where od.item_id != pd.menu_item_id;
select distinct(pd.category)
from orders od inner join product pd
on od.item_id = pd.menu_item_id;
#what is the number of orders that happened during time of day
select count(od.order_id), od.time_of_day as time_of_day_orders
from orders od left join product pd
on od.item_id = pd.menu_item_id
group by od.time_of_day;
#what is the distribution of orders across days of the week
select od.order_id, od.day_name as orders_across_days_of_week
from orders od left join product pd
on od.item_id = pd.menu_item_id;
select count(od.order_id), od.day_name
from orders od inner join product pd
on od.item_id = pd.menu_item_id
group by od.day_name;
#which category has the highest total sale/revenue
select pd.category, count(od.order_id) * pd.price as category_with_highest_sales
from orders od right join product pd
on od.item_id = pd.menu_item_id
group by pd.category, pd.price
order by category_with_highest_sales desc
limit 1;
#what month has the highest sales
select od.month_name, count(od.order_id) * pd.price as month_with_highest_sales
from orders od left join product pd
on od.item_id = pd.menu_item_id
group by od.month_name, pd.price
order by month_with_highest_sales desc
limit 1;
#which day of the week alongside category generates the highest revenue
select od.day_name, pd.category, count(od.order_id) * pd.price
from orders od right join product pd
on od.item_id = pd.menu_item_id
group by od.day_name, pd.category, pd.price; 
#what is the average price that was shown on each day
select od.day_name,  avg(pd.price) as average_price_on_each_day
from orders od left join product pd
on od.item_id = pd.menu_item_id
group by pd.price, od.day_name;
#show items/products with items less than 5 orders
select pd.item_name, od.order_id
from orders od left join product pd
on od.item_id = pd.menu_item_id
having od.order_id < 5;




