create database p1;
use p1;
create table sales(transactions_id int,	sale_date date,	
sale_time time,	customer_id int ,	gender varchar(15) , age int ,	category varchar(15),	quantiy	int,
price_per_unit float,	cogs float,	total_sale	float );		
select count(*) from sales;
select*from sales;
select*from sales where price_per_unit is null;
select*from sales where category is null;
select*from sales where transactions_id = 679;

-- how many unique customers do we have ? - 155 new customer hai !!
select count(distinct customer_id) as unique_sales from sales ;
select distinct category as unique_category from sales 

-- data analysis questions 

-- all transctions where category is clothing and quantity  sold is more than 4 in the month of NOV-2022?
select * from sales where category = 'clothing' and quantiy >= 4 and sale_date between '2022-11-01' and '2022-11-30' ; 

-- calculate total sale for each category 
select sum(total_sale),category from sales group by category;

-- avg age of cutsomer who purchased from beauty category 
select round(avg(age),2) from sales where category='beauty';

-- find all transactions where total sale is > 1000
select * from sales where total_sale > 1000;

-- total no fo transactions made by each gender in each category 
select category,gender,count(transactions_id) from sales group by category,gender order by category;

-- avg sale of each month ? best selling month in each year 
select * from (
select year(sale_date),month(sale_date),avg(total_sale),
rank() over (partition by year(sale_date) order by avg(total_sale) desc ) as rank_column
from sales 
group by year(sale_date),month(sale_date) ) as t1 
where rank_column = 1 ;

-- to find top5 customers based on highest total sales 
select * from
(select customer_id, sum(total_sale), rank() over(order by sum(total_sale) desc) as rank_column
from sales group by customer_id ) as t1
where rank_column <=5 ;

-- no of unique customer who purchased items from each category 
select count(distinct customer_id) as unique_customer,category from sales group by category; 

-- create each shift and no of orders
select 
case 
when hour(sale_time) <= 12 then 'morning'
when hour(sale_time) between 12 and 17 then 'afternoon'
else 'evening'
end as shift ,
count(*) as total_orders
from sales 
group by shift ;

-- end of project !!!
