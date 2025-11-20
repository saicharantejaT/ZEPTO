create database zepto_project;
use zepto_project;

create table zepto_DATA(
sku_id serial primary key,
category varchar(120),
name varchar(150) not null,
MRP numeric(8,2),
discountpercent numeric(5,2),
availableQuantity integer,
discountedsellingprice numeric(8,2),
weightInGm integer,
outOfStock boolean,
quantity integer
);



drop table zepto;

select count(*) from zepto_DATA;

select * from zepto;



show tables;

select count(*) from zepto;


select* from zepto;

select* from zepto limit 10;



---  NULL VALUES

SELECT * FROM zepto
where name is null
or
 category is null
 or
  MRP is null
 or
discountpercent is null
 or
discountedsellingprice is null
 or
weightInGmS is null
or
availableQuantity  is null
OR
OUTOFSTOCK IS NULL
OR
quantity IS NULL;

-- DIFFERENT PRODUCT CATEGORIES
SELECT distinct CATEGORY
FROM ZEPTO
order by CATEGORY;

-- PRODUCTS IN STOCK VS OUT OF STOCK
SELECT OUTOFSTOCK,COUNt(*)
FROM ZEPTO
GROUP BY OUTOFSTOCK;


SELECT *FROM ZEPTO;

-- PRODUT NAME PRESENT MULTIPLE TIMES


SELECT 
    NAME, 
    COUNT(SKU_ID) AS "NUMBER OF SKUS"
FROM ZEPTO
GROUP BY NAME
HAVING COUNT(SKU_ID) > 1
ORDER BY COUNT(SKU_ID) DESC
LIMIT 0, 500;

-- DATA CLEANING

-- PRODUCTS WITN PRICE ZERO
SELECT * FROM zepto
WHERE MRP = 0 OR DISCOUNTEDSELLINGPRICE =0;

SET SQL_SAFE_UPDATES = 0; 
DELETE FROM ZEPTO WHERE MRP = 0;
SET SQL_SAFE_UPDATES = 1;

-- CONVERT PAISE TO RUPEES

UPDATE ZEPTO
SET MRP = MRP/100.0,
DISCOUNTEDSELLINGPRICE = DISCOUNTEDSELLINGPRICE/100.0;

SELECT MRP,DISCOUNTEDSELLINGPRICE FROM ZEPTO;

-- Q1. Find the Top 10 Best-Value Products based on discount percentage

SELECT distinct NAME , MRP, DISCOUNTPERCENT
FROM zepto
order by DISCOUNTPERCENT DESC
LIMIT 10;

-- Q2. What are the Products with High MRP but Out of Stock

select distinct name , mrp
from zepto
where outofstock = true and mrp >300.0
order by mrp desc;

select mrp from zepto;


-- Q3. Estimated Revenue for each category

select category,
sum(discountedsellingprice * availablequantity) as total_revenue
from zepto 
group by category
order by total_revenue;

-- Q4. find all Products where MRP > ₹500 and discount < 10%

select distinct name , mrp , discountpercent 
from zepto
where mrp >500 and discountpercent < 10
order by mrp desc , discountpercent desc;

-- Q5. identify the Top 5 Categories with the Highest Average Discount percentage.

select category,
round(avg(discountpercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;

-- Q6. find the Price per Gram for products above 100g and  sort by best value

SELECT DISTINCT 
    NAME, 
    weightingms, 
    discountedSellingPrice,
    ROUND(discountedSellingPrice / weightingms, 2) AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;


-- Q7. Group Products into Categories (Low, Medium, Bulk)

select distinct name , weightingms,
case when weightingms < 1000 then "low"
     when weightingms < 5000 then "medium"
     else "bulk"
     end as weight_category
     from zepto;
     
     
-- Q8 what is the total inventory weight per category

select category,
sum(weightingms * availableQuantity) as total_weight
from zepto
group by category
order by total_weight;

