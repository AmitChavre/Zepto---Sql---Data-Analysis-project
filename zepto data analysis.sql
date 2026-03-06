create database zeptoinventory

use zeptoinventory

select * from zepto

SELECT 
    ROW_NUMBER() OVER (ORDER BY Category) AS row_id,
    *
FROM zepto

select top 10 * from zepto

select count(*) from zepto

select * from zepto where name is null
or 
category is null
or 
mrp is null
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
quantity IS NULL


-- Differant product Category 

select distinct category from zepto 
order by category

-- product with price = 0

select * from zepto 
where mrp = 0 or discountedSellingPrice = 0

select mrp,discountedsellingprice from zepto

-- converted paise to rupees

update zepto 
set mrp = mrp / 100.0,
discountedsellingprice = discountedsellingprice / 100.0

select mrp,discountedsellingprice from zepto

-- data analysis

--1) find the top 10 best value products based on the discount percentage 

select top 10 * from zepto

select distinct top 10 name,mrp,discountpercent from zepto 
order by discountpercent desc

--2) What are the Products with High MRP but Out of Stock

select distinct name, mrp from zepto 
where outofstock = 1 and mrp > 300
order by mrp desc

--3) calculated estimated revenue by each category

select category ,sum (discountedSellingPrice * availablequantity) as total_revenue from zepto 
group by category 
order by total_revenue

-- 4) Find all products where MRP is greater than ?500 and discount is less than 10%.

select distinct name,mrp,discountpercent from zepto
where mrp > 500 and discountpercent < 10
order by mrp desc , discountpercent desc


-- 5) Identify the top 10 categories offering the highest discount percentage.

select top 10 * from zepto

select top 10 category,max(discountpercent) as max_discount from zepto 
group by category
order by max_discount desc

-- 6) Identify the top 5 categories offering the highest average discount percentage

select top 5 category, round(avg(discountpercent),2) as avg_discount from zepto
group by category 
order by avg_discount desc

-- 7) Find the price per gram for products above 100g and sort by best value.

select name ,discountedsellingprice,weightingms, 
round (discountedsellingprice/weightingms,2) as price_per_gram 
from zepto
where weightingms >= 100
order by price_per_gram

--8) Group the products into categories like Low, Medium, Bulk.

select distinct name , weightingms ,
case when weightingms < 1000 then 'Low'
     when weightingms < 5000 then 'Medium'
	 else 'Bulk'
	 end as weight_category from zepto

-- 9) What is the Total Inventory Weight Per Category 

SELECT category,
SUM(CAST(weightInGms AS BIGINT) * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;



