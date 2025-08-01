# Coffee-Shop-Sales-Analysis
**📌 Overview**

This project showcases a comprehensive SQL-based data analysis of a fictional coffee shop's sales transactions. It covers data cleaning, transformation, and analytical querying using MySQL. The goal is to derive actionable business insights from raw transactional data through structured queries and aggregate functions.

The project simulates a real-world business case and demonstrates skills in: 

SQL querying

Data cleaning and formatting

Time-based and category-based analytics

Advanced use of window functions, aggregates, and case logic

**🛠️ Tools & Technologies**

MySQL (SQL Workbench)

CSV Dataset

Window Functions (LAG, OVER)

Aggregate Functions (SUM, COUNT, AVG)

Date & Time Functions

Safe Update Mode Handling

**📂 Project Files**

| File Name               | Description                                   |
| ----------------------- | --------------------------------------------- |
| `Coffee Shop Sales.csv` | Raw transactional data                        |
| `querry.sql`            | Full SQL script including cleaning & analysis |
| `README.md`             | Documentation (this file)                     |
|`coffe_shop_querry_document.pdf`| Querry and its result                  |

**📊 Key Objectives & Analysis**

This SQL project answers 17+ real business questions, including:

**Query Topic	Description**
| Query Topic                         | Description                                          |
| ----------------------------------- | ---------------------------------------------------- |
| 🔸 Total Monthly Sales              | `SUM(unit_price * transaction_qty)` grouped by month |
| 🔸 Month-on-Month Sales Growth      | % growth using `LAG()` window function               |
| 🔸 Orders in May                    | Total number of transactions for May                 |
| 🔸 MOM Growth in Orders             | % increase in order count (April to May)             |
| 🔸 Quantity Sold                    | Quantity sold per month and % change                 |
| 🔸 Sales on Specific Date           | (e.g., 18-05-2023)                                   |
| 🔸 Weekend vs Weekday Sales         | For February using `DAYOFWEEK()`                     |
| 🔸 Sales by Store Location          | Total sales by different locations                   |
| 🔸 Average Daily Sales              | Using nested queries                                 |
| 🔸 Daily Sales Trend                | For May                                              |
| 🔸 Comparing Daily Sales to Average | Above/Below/Equal classification                     |
| 🔸 Top-Selling Product Categories   | By revenue                                           |
| 🔸 Top 10 Products                  | By sales amount                                      |
| 🔸 Sales by Day & Hour              | E.g., Tuesday at 8 AM                                |
| 🔸 Sales by Weekday                 | Full week breakdown                                  |
| 🔸 Sales by Hour of Day             | Hour-wise trend in May                               |

**📈 Insights Generated:**

📅 May had the highest total sales among the analyzed months.

🔼 Sales grew significantly from April to May.

🛍️ Certain product types consistently outperformed others.

📍 Location-based differences in performance help prioritize investment.

⏰ Peak sales hours and weekdays help schedule staff and promotions.

