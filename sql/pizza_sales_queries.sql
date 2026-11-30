create database if not exists pizza_sales;
use pizza_sales;
RENAME TABLE pizza_sales_2 TO pizza_sales;
select count(*) from pizza_sales;
select * from pizza_sales;

#KPI
-- Total Reveune
select round(sum(total_price),2) as total_revenue from pizza_sales;

-- Total Sales
select count(distinct order_id) as total_sales from pizza_sales;

-- Average order value
select round(sum(total_price)/count(distinct order_id),2) as Average_order_value from pizza_sales;

-- Total Pizza's Sold
select sum(quantity) as Total_Pizzas_Sold from pizza_sales;

-- Total Orders
select count(distinct order_id) as Total_Orders from pizza_sales;

-- Average Pizzas Per Order
select round(sum(quantity)/count(distinct order_id),2) as Avg_Pizzas_Per_Order from pizza_sales;


-- Analysis

-- Monthly Trend for Total Orders
select monthname(str_to_date(order_date,'%d-%m-%y')) as month_name,round(sum(total_price),2) as total_sales from pizza_sales
group by month_name order by total_sales desc;

-- DayWise Trend for Total Orders 
select dayname(str_to_date(order_date,'%d-%m-%y')) as day_name,count(distinct order_id)as total_orders from pizza_sales
group by day_name order by total_orders desc;

-- Percentage of Pizza Sales Category wise
select pizza_category,round(sum(total_price),2) as total_price,
round(sum(total_price)*100/(select sum(total_price) from pizza_sales),2) as percentage
from pizza_sales
group by pizza_category order by percentage desc;

-- percentage of pizza by size
select pizza_size,round(sum(total_price),2) as total_sales,round(sum(total_price)*100/(select sum(total_price) from pizza_sales),2) as percentage 
from pizza_sales
group by pizza_size
order by percentage desc;

-- total pizzas sold by pizza size and category
select pizza_size,sum(quantity) as total_pizzas_sold
from pizza_sales
group by pizza_size
order by total_pizzas_sold desc;

select pizza_category,sum(quantity) as total_pizzas_sold
from pizza_sales
group by pizza_category
order by total_pizzas_sold desc;

-- revenue by pizza name
select pizza_name, round(sum(total_price),2) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue
limit 5;

-- Top and Bottom Analysis
-- Top Pizza by revenue
select pizza_name,round(sum(total_price),2) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;
-- Bottom Pizza by revenue
select pizza_name,round(sum(total_price),2) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue asc
limit 5;

-- Top pizzas by orders
select pizza_name,count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders desc
limit 5;

-- Bottom pizzas by orders
select pizza_name,count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders asc
limit 5;

-- Top pizzas by Quantity sold
select pizza_name,sum(quantity) as quantity_sold from pizza_sales
group by pizza_name
order by quantity_sold desc
limit 5;

-- Bottom pizzas by Quantity sold
select pizza_name,sum(quantity) as quantity_sold from pizza_sales
group by pizza_name
order by quantity_sold asc
limit 5;