# 🛒 Zepto E-commerce Sales Analysis | SQL Project

## 📌 Project Overview

This project focuses on analyzing a Zepto-style quick-commerce product dataset using SQL. The objective is to explore product pricing, discounts, stock availability, category-wise revenue, and inventory distribution to generate meaningful business insights.

## 🖼️ Project Preview

![Zepto E-commerce Sales Analysis](images/Zepto_Ecommerce_Sales_Analysis.jpeg)

## 📂 Dataset Information

- **Total Records:** 3,732
- **Total Categories:** 14
- **Business Questions:** 8
- **Data Format:** CSV
- **Database:** PostgreSQL

### Dataset Columns

- `sku_id`
- `category`
- `name`
- `mrp`
- `discountPercent`
- `availableQuantity`
- `discountedSellingPrice`
- `weightInGms`
- `outOfStock`
- `quantity`

## 🎯 Business Objectives

- Identify top products based on discount percentage.
- Find high-MRP products that are out of stock.
- Analyze estimated category-wise revenue.
- Examine product pricing and discount trends.
- Calculate price per gram for products.
- Explore inventory distribution and product weight.

## 📊 Key Business Questions

1. Find the top 10 best-value products based on discount percentage.
2. Which products have a high MRP but are out of stock?
3. Calculate estimated revenue for each product category.
4. Find products where MRP is greater than ₹500 and discount is less than 10%.
5. Identify the top 5 categories offering the highest average discount percentage.
6. Find the price per gram for products above 100 grams and sort by best value.
7. Group products into Low, Medium, and Bulk weight categories.
8. Calculate total inventory weight per category.

## 🛠️ Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin
- CSV Dataset

## 💡 SQL Concepts Used

- Database and Table Creation
- SELECT Statements
- WHERE Filtering
- ORDER BY
- GROUP BY
- Aggregate Functions (COUNT, SUM, AVG)
- DISTINCT
- HAVING
- CASE Statements
- Data Cleaning
- UPDATE and DELETE Operations

## 📈 Key Project Highlights

- Explored 3,732 product records across 14 categories.
- Analyzed product discounts and pricing patterns.
- Examined in-stock and out-of-stock products.
- Estimated category-wise revenue.
- Compared product value using price-per-gram calculations.
- Evaluated inventory distribution across categories.

## 📁 Project Structure

| File Name | Description |
|---|---|
| `Dataset_Zepto_Ecommerce_Sales.csv` | Original dataset |
| `Zepto_Ecommerce_Sales_Analysis.sql` | SQL queries and analysis |
| `SQL_Query_Results_Dataset.pdf` | SQL query results and screenshots |
| `Zepto_SQL_Project_Intro.pdf` | Project introduction and overview |
| `images/Zepto_Ecommerce_Sales_Analysis.webp` | Project infographic |

## 🚀 How to Run This Project

1. Clone or download this repository.
2. Import the CSV dataset into PostgreSQL.
3. Create the database and product table.
4. Open the SQL file in pgAdmin.
5. Execute the SQL queries.
6. Review the query results and business insights.

## 🏆 Project Outcome

This project demonstrates how SQL can be used to explore e-commerce product data, evaluate pricing and discounts, identify stock availability issues, and analyze inventory distribution to support data-driven business decisions.

## 📌 Key Skills

SQL | Data Analysis | Data Exploration | Data Cleaning | PostgreSQL | Aggregate Functions | CASE Statements | Business Insights

---

Zepto-Ecommerce-Sales-Analysis-SQL/
│
├── README.md
├── Dataset_Zepto_Ecommerce_Sales.csv
├── Zepto_Ecommerce_Sales_Analysis.sql
├── SQL_Query_Results_Dataset.pdf
├── Zepto_SQL_Project_Intro.pdf
│
└── images/
    └── Zepto_Ecommerce_Sales_Analysis.webp

**Project Category:** Data Analytics | SQL | E-commerce

**Created by:** Aman Prasad
**Gmail**: amanprasad3984@gmail.com
**Linkedin**: https://www.linkedin.com/in/aman-prasad-07293b212/
