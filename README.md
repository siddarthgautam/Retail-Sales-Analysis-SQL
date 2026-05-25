# 🛍️ Retail Sales Analysis — SQL Project

## 📌 Project Overview
This project explores a retail sales dataset using **MySQL**. It covers data cleaning, data exploration, and solving real-world business problems using SQL queries including aggregations, window functions, CTEs, and conditional logic.

---

## 🗃️ Dataset
- **Table:** `rsales_verticals`
- **Database:** `sale_data`
- **Records:** ~2000 transactions
- **Time Period:** 2022 – 2023

### Columns
| Column | Description |
|---|---|
| transactions_id | Unique transaction ID |
| sale_date | Date of sale |
| sale_time | Time of sale |
| customer_id | Customer identifier |
| gender | Male / Female |
| age | Age of customer |
| category | Product category (Clothing, Beauty, Electronics) |
| quantiy | Units sold |
| price_per_unit | Price per unit |
| cogs | Cost of goods sold |
| total_sale | Total sale amount |

---

## 🧹 Data Cleaning
- Checked total record count
- Identified and handled NULL values across all columns

---

## 🔍 Data Exploration
- Total number of sales
- Number of unique customers
- Number of unique product categories

---

## 💼 Business Problems Solved

1. Retrieve all sales made on a specific date (2022-11-05)
2. Retrieve Clothing transactions with quantity ≥ 4 in November 2022
3. Total sales revenue for each category
4. Average age of customers who purchased Beauty products
5. Transactions where total sale is greater than ₹1500
6. Total number of sales by gender in each category
7. Average sale per month + best performing month per year *(Window Function)*
8. Top 5 customers based on total purchase amount
9. Unique number of customers per category
10. Number of orders per shift — Morning / Noon / Evening *(CTE)*
11. Category with most revenue and highest transaction volume
12. Age group that spends the most
13. Peak sales hours during the day
14. Category with best profit margin after COGS
15. Month-over-month revenue trend
16. Gender-based category preferences
17. Year-over-year business performance (2022 vs 2023)

---

## 🛠️ Tools Used
- **MySQL 8.0**
- **MySQL Workbench**

---

## 🚀 How to Run
1. Create the database: `CREATE DATABASE sale_data;`
2. Use the database: `USE sale_data;`
3. Create the table using the schema in the SQL file
4. Import the CSV dataset into `rsales_verticals`
5. Run the queries in `Retail_Sales_Analysis.sql`

---

## 📂 Files
- `Retail_Sales_Analysis.sql` — All SQL queries
- `README.md` — Project documentation
