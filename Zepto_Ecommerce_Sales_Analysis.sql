--Creating Database
Create Database Zeptp_Project_db;

--Table Create

Drop table if exists Zepto_tb;

create table Zepto_tb 
        (
			sku_id Serial primary key, 
			Category varchar (100),
			name varchar (120) Not Null,	
			mrp	numeric (8,2),
			discountPercent	numeric(5,2),
			availableQuantity integer,	
			discountedSellingPrice numeric(8,2),	
			weightInGms	integer,
			outOfStock boolean,	
			quantity integer
         );

Select * from zepto_tb;

--Data Import

--Data Exploration 

--Count of Rows 

Select Count(*) from Zepto_tb

--Sample Data
Select * from Zepto_tb
limit 3;

--Data Cleaning Null Values 

Select * from zepto_tb
where Category is null;

------

Select * from zepto_tb
where Name is null
or Category is null 
or mrp is null
or discountpercent is null 
or availablequantity is null
or discountedsellingprice is null
or weightingms is null
or outofstock is null
or quantity is null;

--Different Product Ctaegories

Select distinct category from zepto_tb
order by category;

--Product in Stock and Out of Stock 
Select * from zepto_tb

Select outofstock,count(sku_id)
from zepto_tb
group by outofstock;

--Product name with Multiple Counts 

Select name as "Product Name", count(sku_id) as "Number of SKU"
From Zepto_tb 
Group by name 
having count(sku_id)>1
order by count(sku_id) desc;

--Data Cleaning with Pricing 

Select * from zepto_tb 
Where mrp = 0 or discountedsellingprice = 0; 

--Deleting where mrp=0
Delete from zepto_tb 
Where mrp = 0 or discountedsellingprice = 0; 

--DATA ANALYSIS

-- Q1. Find the Top 10 best-value products based on the discount percentage.

Select name, discountpercent
from zepto_tb
order by discountpercent desc
limit 10;

--To View Entire Table
Select * from zepto_tb

-- Q2. What are the product with high MRP but Out of stock. 

Select distinct name, mrp
from zepto_tb
where outofstock = True and mrp > 250
order by mrp desc;

--updating paisa to Rupees

Update Zepto_tb
set mrp = mrp/100,
discountedsellingprice = discountedsellingprice/100;

-- Q3. Calculate Estimated Revenue for each category.

Select Category, sum(availablequantity * discountedsellingprice) as "Total Revenue"
from zepto_tb
group by category
order by "Total Revenue" desc;

--To View Entire Table
Select * from zepto_tb

-- Q4. Find all products where MRP is greater than 500rs amd discount is less than 10%.

Select distinct name,mrp, discountpercent from zepto_tb
where mrp > 500 and discountpercent < 10 
order by mrp desc, discountpercent desc;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

--To View Entire Table
Select * from zepto_tb

select category, round(avg(discountpercent),2) as "Avg Discount"
from zepto_tb
group by category 
order by "Avg Discount" desc 
limit 5;

-- Q6. Find the price per gram for product above 100g and sort by best value.

--To View Entire Table
Select * from zepto_tb

select name, weightingms, discountedsellingprice,
round(discountedsellingprice/weightingms,2) As "Price per gram"
from zepto_tb
where weightingms > 100
order by "Price per gram" desc;

-- Q7. Group the products into categories like low, Medium, bulk.

select name, weightingms,
case When weightingms < 1000 Then 'Low'
     When weightingms < 5000 Then 'Medium'
	 Else 'Bulk'
End As "Weight Category"
From Zepto_tb
order by "Weight Category";


-- Q8. What is Total Inventory Weight Per Category 

select category, sum(weightingms * availablequantity) as "Total inventory weight"
from zepto_tb
group by category 
order by "Total inventory weight";

-- END 