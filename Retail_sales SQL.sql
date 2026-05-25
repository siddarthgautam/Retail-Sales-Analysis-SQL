create database sale_data;
use sale_data;
create table rsales_verticals 
(
        transactions_id int primary key,
        sale_date date,
		sale_time time,
		customer_id bigint,
	gender varchar(15),
	age	 int,
    category varchar(15),
    quantiy int,
    price_per_unit float,
    cogs float,
    total_sale float
);
-- Data Cleaning
select
 count(*)
 from rsales_verticals;
 select * from rsales_verticals
 where  transactions_id is null
 or
        sale_date is null
 or
		sale_time is null
 or
		customer_id is null
 or 
	gender is null
 or 
	age is null
 or 
    category is null
    or
    quantiy is null
    or
    price_per_unit is null
    or
    cogs is null
    or
    total_sale is null ;
    
-- Data Exploration   
--  Number of sale 
     select 
       count(*) total_sales
            from rsales_verticals;
            
-- Number of Unique Customers
       select 
          count(distinct customer_id)
             from rsales_verticals;
             
-- Number of unique categories.    
 select 
 distinct (category)
 from rsales_verticals;
 
 
-- Data Analysis and Business Problem
-- 1. Retrive all the data from the  sales made on 2022-11-05. 
select * 
from rsales_verticals 
where sale_date = '2022-11-05';

-- 2. Retrive all the transactions for "Clothing" category where quantity sold was greater than equal to 4 for November 2022. 
select *
from rsales_verticals
where category = 'Clothing'  and quantiy >=4 
  AND MONTH(sale_date) = 11
  AND YEAR(sale_date) = 2022;
  
--  Calculate sum of total sales for each category.
Select category,
sum(total_sale)  
 from rsales_verticals
 group by category;
 
 -- Calculate the average age of the customers who purchasesd "Beauty" products from product category. 
  
SELECT
    ROUND(AVG(age), 2) AS avg_age
FROM rsales_verticals
WHERE category = 'Beauty';

--  Find the transactions where total_sale is greater than 1000.
select * from rsales_verticals
where total_sale > 1500 ;

-- Total number of sale made by each gender in each category. 
Select category, gender,
count(*) as total_number
from rsales_verticals
group by 1,2
order by category;

-- Calculate avg sale of each month. Also find the best month for both the year 
 
 select 
 year, 
 month_name, 
 avg_sale
 from 
 (
 select 
year(sale_date) as year,
monthname(sale_date) AS month_name,
 round(avg(total_sale),2) as avg_sale,
 rank() over (partition by year(sale_date) order by avg(total_sale) desc) as rnk
 from rsales_verticals
 GROUP BY 1,2
 ) as monthly_avg
 where rnk= 1
 order by year;
 
 -- Find the top 5 customers based on the sale purchase. 
 
 select customer_id,
 sum(total_sale) as final_amount
 from rsales_verticals
 group by customer_id
 order by 2 desc 
 limit 5 ;
 
 -- Find the unique number of customers from each category. 
 
 Select category,  
 count( distinct customer_id) as unique_cust
 from  rsales_verticals
 group by category;
 
 -- Evaluate the number of orders per shift ( Morning >12 , Noon between 12 to 5, Evening 5)
 with hourly_sales
 as
 (
 select * ,
 case 
 when hour (sale_time)<12 then 'Morning Shift'
 when  hour (sale_time) between 12 and 17 then 'Noon Shift'
 else
'Evening Shift'
end as shift
from rsales_verticals
)
select shift, 
count(*) as  total_orders
from hourly_sales
group by shift; 

-- Which product category generates the most revenue and has the highest transaction volume?

select category,
count(*) as total_transactions,
sum(total_sale) as final_sale
from rsales_verticals
group by 1
order by final_sale desc;

-- Which age group spends the most?

  select age, 
  COUNT(*) AS transactions,
  SUM(total_sale) AS total_spent,
  ROUND(AVG(total_sale), 2) AS avg_spent
FROM rsales_verticals
WHERE age IS NOT NULL
GROUP BY age
ORDER BY total_spent DESC
limit 5;

-- At what time of day do most sales happen?

select 
hour (sale_time) as hour_day,
count(*) as total_sales,
sum(total_sale) as total_earned
from rsales_verticals
GROUP BY hour_day
ORDER BY total_earned DESC
limit 5;


-- Which category has the best profit margin after subtracting COGS?

 select category,
 sum(total_sale) as revenue,
 sum(cogs) as total_cogs,
 sum(total_sale- cogs) as gross_profit,
 ROUND(SUM(total_sale - cogs) / SUM(total_sale) * 100, 2) AS margin_pct
 from rsales_verticals
 GROUP BY category
ORDER BY margin_pct DESC;


-- Is revenue growing or declining month over month?

select 
monthname(sale_date) as monthly,
YEAR(sale_date) AS year,
count(*) as transactions,
sum(total_sale) as revenue
from rsales_verticals
group by monthly, year
order by monthly, year;


-- Do male and female customers prefer different categories or spend differently?

select gender,
category,
count(*) as transactions,
sum(total_sale) as revenue
from rsales_verticals
group by gender, category
order by gender, category desc;

-- How did business performance change between 2022 and 2023?

select
year(sale_date) as year,
       category,
       COUNT(*) AS transactions,
       SUM(total_sale) AS revenue
FROM rsales_verticals
GROUP BY year, category
ORDER BY category, year;













