# Retail Sales Data Engineering Pipeline

## Project Overview

This project focuses on building a Retail Sales Data Engineering Pipeline using the Olist E-commerce Dataset.

The project covers data ingestion, exploration, cleaning, validation, MySQL database integration, SQL querying, business analysis, and data visualization using Power BI.

The workflow is intentionally manual and non-automated.

## Technology Stack

- **Programming Language:** Python
- **Data Manipulation:** Pandas
- **Development Environment:** Jupyter Notebook in VS Code
- **Database:** MySQL Server
- **Database Management:** MySQL Workbench
- **Python–MySQL Connectivity:** SQLAlchemy and PyMySQL
- **Version Control:** Git and GitHub
- **Data Visualization:** Power BI

## Dataset

The project uses nine CSV datasets from the Olist E-commerce Dataset:

1. `categories.csv`
2. `customers.csv`
3. `geolocations.csv`
4. `older_reviews.csv`
5. `order_items.csv`
6. `order_payments.csv`
7. `orders.csv`
8. `products.csv`
9. `sellers.csv`

## Project Progress

### Day 1 – Data Ingestion
- Loaded all nine CSV datasets into Pandas DataFrames.
- Inspected dataset structure using `head()`, `tail()`, `shape`, `columns`, and `info()`.
- Reviewed column names and data types.

### Day 2 – Data Exploration
- Explored missing values and their percentages.
- Practised `unique()`, `nunique()`, and `value_counts()`.
- Examined dataset structures and relationships.

### Day 3 – Data Cleaning
- Cleaned datasets individually.
- Converted relevant date columns.
- Preserved meaningful missing values.
- Saved cleaned datasets separately from raw files.

### Day 4 – Data Validation
- Checked missing values and duplicate records.
- Validated data types and key uniqueness.
- Reviewed business rules and valid ranges.
- Compared raw and cleaned dataset shapes.

### Day 5 – MySQL Integration
- Connected the Python workflow with MySQL using SQLAlchemy and PyMySQL.
- Used Pandas `to_sql()` to export cleaned datasets.
- Worked with the MySQL database `retail_pipeline_db`.

### Day 6 – SQL Fundamentals
- Practised `SELECT`, `WHERE`, `LIMIT`, and `ORDER BY`.
- Learned aggregate functions: `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
- Practised `GROUP BY`.
- Calculated percentages using subqueries.

### Day 7 – SQL JOINs
- Practised `INNER JOIN` and `LEFT JOIN`.
- Joined customers, orders, payments, products, sellers, and reviews.
- Performed multiple-table joins.
- Calculated revenue by customer city.
- Analysed average review scores by order status.
- Identified the top 10 customers by payment value.
- **Assessment: 10/10**

### Day 8 – Advanced SQL and Business Analysis
- Learned `CASE WHEN`.
- Practised `DISTINCT`.
- Learned `HAVING` for filtering grouped results.
- Practised subqueries.
- Analysed payments by payment type.
- Worked on customer order-frequency analysis.
- Analysed revenue by customer city.

**Status:** Exercises prepared and solutions reviewed; execution and verification are pending.

## Project Rules

- Follow a manual, non-automated workflow.
- Use the agreed technology stack.
- Work with the original Olist datasets.
- Keep raw and cleaned data separate.
- Do not introduce additional technologies without an explicit project scope change.

## Remaining Work

- Complete and verify Day 8 SQL exercises.
- Continue SQL-based business analysis.
- Build the Power BI dashboard.
- Complete project documentation.
- Review the overall project workflow.
- Prepare the final project explanation.

## Project Deadline

**31 December 2026**

## Repository

GitHub: https://github.com/zuzaki-18/retail_data_pipeline_olist
