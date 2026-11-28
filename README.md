# 🍽️ Swiggy Sales Analysis | SQL Server Project

An end-to-end SQL data analytics project focused on cleaning, transforming, modelling, and analyzing Swiggy food delivery data to uncover meaningful business insights.

## 📌 Project Overview

This project analyzes Swiggy's food delivery dataset using **Microsoft SQL Server**. The goal is to transform raw data into a structured analytical database and perform business-focused analysis to understand order trends, restaurant performance, cuisine popularity, and revenue distribution.

The project follows a structured data analytics workflow, from data quality validation to dimensional modelling and business analysis.

## 🎯 Business Objectives

- Improve raw dataset quality through data cleaning and validation.
- Identify and remove duplicate records.
- Design a Star Schema for efficient analytical querying.
- Analyze restaurant and cuisine performance.
- Identify the most popular dishes and food categories.
- Explore geographical order distribution.
- Generate insights to support business decision-making.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Database management |
| SQL / T-SQL | Data querying and analysis |
| CTEs | Data transformation |
| Window Functions | Duplicate identification and removal |
| Joins | Relational data analysis |
| Star Schema | Dimensional data modelling |

## 📂 Project Workflow

### 1. Data Cleaning & Validation

Performed data quality checks on the raw `swiggy_data` table.

- Checked NULL values across important columns.
- Identified blank and empty string records.
- Detected duplicate records using GROUP BY.
- Removed duplicate records using `ROW_NUMBER()` and CTEs.

### 2. Dimensional Modelling – Star Schema

Designed a Star Schema to organize the dataset into dimension tables and a central fact table.

**Dimension Tables:**

| Table | Description |
|---|---|
| dim_date | Date, year, month, quarter, day and week |
| dim_location | State, city and location |
| dim_restaurant | Restaurant names |
| dim_category | Food categories and cuisines |
| dim_dish | Dish names |

**Fact Table:**

`fact_swiggy_orders`

Contains measurable business attributes:

- Order ID
- Date ID
- Location ID
- Restaurant ID
- Category ID
- Dish ID
- Price (INR)
- Rating
- Rating Count

### 3. Business Analysis & SQL Queries

The project includes SQL queries for the following business questions:

**Location-Based Analysis**
- Top 10 cities by order volume.
- Revenue distribution by location.

**Restaurant Performance**
- Top 10 restaurants based on total orders.

**Category & Cuisine Analysis**
- Most popular food categories.
- Most ordered dishes.
- Cuisine performance based on total orders and average ratings.

## 📊 Key SQL Concepts Demonstrated

- SELECT, WHERE, GROUP BY and ORDER BY
- Aggregate Functions (COUNT, SUM, AVG)
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER)
- INNER JOIN
- CASE WHEN
- Data Cleaning and Deduplication
- Primary Keys and Foreign Keys
- Dimensional Modelling

## 📁 Repository Structure

```text
swiggy-sales-analysis/
│
├── SQLQuery1.sql
│
├── Business Requirements.pdf
│
└── README.md
```

## 🚀 How to Run the Project

1. Install Microsoft SQL Server.
2. Open SQL Server Management Studio (SSMS).
3. Import or create the Swiggy dataset table named `swiggy_data`.
4. Verify that the dataset columns match the SQL script.
5. Open `SQLQuery1.sql` in SSMS.
6. Execute the SQL queries in the appropriate sequence.
7. Explore the resulting dimension tables, fact table, and analytical queries.

**Note:** The raw dataset is not included in this repository. You need to provide the source dataset before executing the queries.

## 💡 Project Learnings

Through this project, I gained practical experience in:

- Working with real-world structured datasets.
- Identifying and handling data quality issues.
- Writing analytical SQL queries.
- Implementing dimensional data modelling.
- Understanding relational database design.
- Translating business requirements into SQL-based analysis.

## 👨‍💻 Author

Prabhavathi C

Aspiring Data Analyst | SQL | Python | Power BI

⭐ If you find this project useful, consider giving this repository a star!
