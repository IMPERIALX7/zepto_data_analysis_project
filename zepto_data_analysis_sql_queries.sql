drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--data exploration

--count of rows
select count(*)
from zepto;

--sample data
select * from zepto 
limit 10;

--null values
select * from zepto 
where name IS NULL 
OR 
category IS NULL 
OR 
mrp IS NULL 
OR 
discountPercent IS NULL 
OR 
discountedSellingPrice IS NULL 
OR 
weightInGms IS NULL 
OR 
availableQuantity IS NULL 
OR 
outOfStock IS NULL 
OR 
quantity IS NULL ;


--different product categories
select distinct category 
from zepto
order by category


-product in stock vs out of stock 
select outOfStock,count(sku_id) 
from zepto
group by outOfStock


--product names present multiple times
select name,count(sku_id) as "NO. OF SKUs"
from zepto
group by name
having count(sku_id)>1
order by count(sku_id) desc

--data cleaning

--product with price =0
select *
from zepto 
where mrp=0 or discountedSellingPrice=0

delete from zepto 
where mrp=0


--convert paise to rupee
update zepto 
set mrp=mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0

select mrp,discountedSellingPrice
from zepto


--Data Analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
select distinct name,mrp,discountPercent
from zepto 
order by discountPercent desc
limit 10


--Q2.What are the Products with High MRP but Out of Stock
select distinct name,mrp,outOfStock
from zepto 
where mrp>350 and outOfStock=true
order by mrp desc


--Q3.Calculate Estimated Revenue for each category
select category,SUM(discountedSellingPrice*availableQuantity)as revenue
from zepto
group by category 
order by revenue desc


-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
select distinct name,mrp,discountPercent
from zepto
where mrp>500 and discountPercent<10
order by discountPercent,mrp desc


-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category,round(avg(discountPercent),2)as avg_discount
from zepto 
group by category 
order by avg_discount desc
limit 5


-- Q6. Find the price per gram for products above 100g and sort by best value.
select name,weightInGms,discountedSellingPrice,quantity,
round((discountedSellingPrice/weightInGms),2)as price_per_gm
from zepto 
where weightInGms>100
order by price_per_gm


--Q7.Group the products into categories like Low, Medium, Bulk.
select name,weightInGms,
case when weightInGms<1000 then 'Low'
	 when weightInGms<2000 then 'Medium'
	 else 'Bulk'
	 end as weight_category
from zepto 


--Q8.What is the Total Inventory Weight Per Category 
select category,sum(weightInGms*availableQuantity) as total_wt
from zepto
group by category 
order by total_wt desc