
select* from pizza_sales
/*1. KPI'S*/

/*Total Revenue*/

select SUM(total_price)as Total_Revenue from pizza_sales

/*Average Order value*/

select SUM(total_price)/Count(Distinct order_id)as Average_Order_Value from pizza_sales

/*Total Pizza Sold*/

select sum(quantity)as Total_Pizza_Sold from pizza_sales

/*Total Orders*/

select count(distinct order_id)as Total_orders from pizza_sales

/*Average Pizzas Per Order*/

select cast( cast(sum(quantity)as decimal(10,2))/cast(count(distinct order_id)as decimal(10,2))as decimal (10,2))as Average_Pizza_Per_Order from pizza_sales

/*2. CHARTS REQUIREMENT*/

/*Daily Trends for Total Orders*/

select*from pizza_sales


select datename(DW,order_date)as order_day,count(distinct order_id)as Total_orders
from pizza_sales
group by datename(DW,order_date)

--Hourly Trend for total orders

select DATEPART(hour,order_time)as order_hours,count(distinct order_id)as Total_orders
from pizza_sales
group by DATEPART(hour,order_time)
order by DATEPART(hour,order_time)

--Percentage of sales by pizza category

select pizza_category,cast(sum(total_price)as decimal(10,2)) as Total_sales,cast(sum(total_price)*100/(select sum(total_price)
from pizza_sales)as decimal(10,2))as PCT
from pizza_sales
group by pizza_category

--Percentage of sales by pizza category for month January


select pizza_category,sum(total_price) as Total_sales,sum(total_price)*100/(select sum(total_price)
from pizza_sales where month(order_date)=1)as PCT
from pizza_sales
where month(order_date)=1
group by pizza_category

--for quater mean 4 months

select pizza_category,sum(total_price) as Total_sales,sum(total_price)*100/(select sum(total_price)
from pizza_sales where datepart(quarter,order_date)=1)as PCT
from pizza_sales
where datepart(quarter,order_date)=1
group by pizza_category

--Percentage  of sales by pizza size

select*from pizza_sales
select pizza_size,cast(sum(total_price)as decimal(10,2))as Total_sales,cast(sum(total_price)*100/
(select sum(total_price) from pizza_sales 
)as decimal(10,2))as PCT
FROM pizza_sales

group by pizza_size

order by PCT desc

--For quarter time

select pizza_size,cast(sum(total_price)as decimal(10,2))as Total_sales,cast(sum(total_price)*100/
(select sum(total_price) from pizza_sales where Datepart(quarter,order_date)=1
)as decimal(10,2))as PCT
FROM pizza_sales
where Datepart(quarter,order_date)=1
group by pizza_size

order by PCT desc



--Total Pizza Sold by Pizza Category

select pizza_category,sum(quantity)as Total_Pizza_Sold
from pizza_sales
group by pizza_category 
order by Total_Pizza_Sold desc

--Top 5 best sellers by total Pizza sold

select   top 5 pizza_name,sum(quantity)as Total_Pizzas_sold
from pizza_sales
group by pizza_name
order by sum(quantity)desc 

--Bottom 5 sellers by total pizza sold

select   top 5 pizza_name,sum(quantity)as Total_Pizzas_sold
from pizza_sales
group by pizza_name
order by sum(quantity)






