# Retail Sales Data Engineering Pipeline

## 1. Project Overview

The **Retail Sales Data Engineering Pipeline** is a hands-on data engineering project built using the Olist E-commerce Dataset.

The objective is to work with raw retail sales data and transform it into structured, cleaned, validated, and analysis-ready data stored in a MySQL database.

The project covers the complete data workflow, starting from data ingestion and exploration to data cleaning, validation, database integration, SQL-based business analysis, and data visualization using Power BI.

This project follows a **manual, non-automated workflow** to understand each stage of the data engineering process and the role of each technology.

## 2. Project Objectives

- Understand and explore real-world retail sales data.
- Perform data cleaning and preprocessing using Python and Pandas.
- Validate data quality and consistency.
- Integrate cleaned datasets into a MySQL database.
- Develop SQL querying and business analysis skills.
- Identify business insights related to orders, customers, payments, products, and delivery performance.
- Build an interactive Power BI dashboard.
- Maintain project documentation and version control using Git and GitHub.

## 3. Technology Stack

| Category | Technology |
|---|---|
| Programming Language | Python |
| Data Manipulation | Pandas |
| Development Environment | Jupyter Notebook in VS Code |
| Database | MySQL Server |
| Database Management | MySQL Workbench |
| Python–MySQL Connectivity | SQLAlchemy and PyMySQL |
| Version Control | Git |
| Repository Hosting | GitHub |
| Data Visualization | Power BI |
| Python Environment | Existing virtual environment: surya1 |

## 4. Dataset Description

This project uses the **Olist Brazilian E-commerce Dataset**, which contains information about customers, orders, products, sellers, payments, reviews, and geographical locations.

The project uses the following nine CSV datasets:

| No. | Dataset | Description |
|---|---|---|
| 1 | categories.csv | Product category information |
| 2 | customers.csv | Customer information |
| 3 | geolocations.csv | Geographical location information |
| 4 | older_reviews.csv | Customer review information |
| 5 | order_items.csv | Individual items within orders |
| 6 | order_payments.csv | Payment information |
| 7 | orders.csv | Order details and status |
| 8 | products.csv | Product information |
| 9 | sellers.csv | Seller information |

## 5. Project Workflow

The project follows these major stages:

1. Data ingestion
2. Data exploration
3. Data cleaning
4. Data validation
5. MySQL database integration
6. SQL fundamentals
7. SQL JOIN operations
8. Advanced SQL and business analysis
9. Advanced SQL business analysis
10. Final SQL business analysis
11. Power BI dashboard development
12. Final documentation and project review

## 6. Day-wise Project Progress

### Day 1 – Data Ingestion

- Loaded all nine CSV datasets into Pandas DataFrames.
- Inspected datasets using:
  - `head()`
  - `tail()`
  - `shape`
  - `columns`
  - `info()`
  - `dtypes`
- Understood the structure of each dataset.
- Kept raw source data separate from cleaned data.

### Day 2 – Data Exploration

- Explored dataset structures and column information.
- Checked missing values and their percentages.
- Practised:
  - `unique()`
  - `nunique()`
  - `value_counts()`
- Examined possible relationships between datasets.
- Identified important columns and potential keys.

### Day 3 – Data Cleaning

- Cleaned datasets individually.
- Inspected and handled missing values.
- Checked duplicate records.
- Converted relevant date columns into datetime format.
- Preserved meaningful missing values.
- Saved cleaned datasets separately from raw source files.

### Day 4 – Data Validation

- Checked missing values and duplicate records.
- Validated column data types.
- Checked key uniqueness.
- Examined valid ranges and business rules.
- Compared raw and cleaned dataset shapes.
- Verified data consistency after cleaning.

### Day 5 – MySQL Database Integration

- Connected Python with MySQL.
- Used SQLAlchemy and PyMySQL for database connectivity.
- Exported cleaned Pandas DataFrames into MySQL using `to_sql()`.
- Worked with the database:

  `retail_pipeline_db`

- Prepared the cleaned datasets for SQL querying and analysis.

### Day 6 – SQL Fundamentals

Learned and practised SQL fundamentals using MySQL Workbench.

Topics covered:

- `SELECT`
- `WHERE`
- `LIMIT`
- `ORDER BY`
- `ASC` and `DESC`
- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `GROUP BY`
- Percentage calculations using subqueries

### Day 7 – SQL JOIN Operations

Practised combining multiple related tables.

Topics covered:

- `INNER JOIN`
- `LEFT JOIN`
- Joining orders with customers.
- Joining orders with payments.
- Joining orders with reviews.
- Joining order items with products and sellers.
- Multiple-table JOIN operations.
- Revenue analysis by customer city.
- Average review score by order status.
- Top 10 customers by payment value.

**Assessment: 10/10**

### Day 8 – Advanced SQL

Learned and practised advanced SQL concepts.

Topics covered:

- `CASE WHEN`
- `DISTINCT`
- `HAVING`
- Subqueries
- Conditional categorization.
- Filtering grouped results.
- Payment value classification.
- Customer order-frequency analysis.
- Revenue analysis by payment type.
- Revenue analysis by customer city.

### Day 9 – Advanced SQL Business Analysis

Worked on date-based analysis, customer analysis, payment analysis, and business calculations.

Topics covered:

- Date extraction using `YEAR()` and `MONTH()`.
- Date difference calculations using `DATEDIFF()`.
- Unique customer counting using `COUNT(DISTINCT)`.
- Customer order-frequency analysis.
- Yearly payment revenue.
- Payment-type percentage contribution.
- Delivery-time classification.
- Order-status percentage analysis.

### Day 10 – Final SQL Business Analysis

Final SQL business analysis exercises focus on:

- Order counts by order status.
- Order cancellation percentage.
- Monthly order trends.
- Overall payment revenue.
- Monthly revenue analysis.
- Revenue by payment type.
- Top 10 cities by revenue.
- Top 10 product categories by sales.
- Average delivery time.
- Average review score by order status.

**Status:** Final Day 10 exercise completion and verification to be recorded.

## 7. Project Folder Structure

The project follows the existing VS Code project structure, with Python notebooks and SQL scripts maintained separately.

```text
retail-sales-data-pipeline/
│
├── notebooks/
│   ├── Python and Pandas notebooks
│   └── MySQL data export notebook
│
├── sql/
│   ├── day_06_sql_fundamentals.sql
│   ├── day_07_sql_joins.sql
│   ├── day_08_advanced_sql.sql
│   ├── day_09_business_analysis.sql
│   └── day_10_final_business_analysis.sql
│
├── src/
│
├── requirements.txt
├── .gitignore
└── README.md
```

*The folder structure above represents the intended organization. Retain existing files and folders rather than renaming or replacing your current project structure.*

## 8. Database Information

**Database Name:** `retail_pipeline_db`

**Database:** MySQL

The database contains the cleaned datasets exported from Python using SQLAlchemy and PyMySQL.

SQL queries are written and executed directly in **MySQL Workbench**.

SQL scripts are stored separately in the project's `sql` folder and maintained using Git.

## 9. Business Analysis Areas

The project explores several retail business areas:

| Business Area | Analysis |
|---|---|
| Orders | Order status, order volume, cancellations |
| Customers | Customer activity and order frequency |
| Payments | Revenue, payment types, average payment |
| Products | Product categories and sales |
| Sellers | Seller-related order item information |
| Delivery | Delivery duration and performance |
| Reviews | Customer satisfaction and review scores |
| Geography | Revenue and customer distribution by city |


## 10. Project Scope and Working Principles

- Follow a manual, non-automated workflow.
- Use the agreed technology stack.
- Work with the original Olist datasets.
- Maintain separation between raw and cleaned data.
- Store Python notebooks and SQL scripts separately.
- Use Git and GitHub to track project progress.
- Do not introduce additional technologies without an explicit project scope change.

Automated orchestration tools such as Airflow and additional platforms such as Databricks are outside the agreed project scope.

## 11. Project Deadline

**31 December 2026**

## 12. GitHub Repository

**Repository:** [retail_data_pipeline_olist](https://github.com/zuzaki-18/retail_data_pipeline_olist)

The repository contains the project notebooks, SQL scripts, documentation, and other project files.

---

**Project:** Retail Sales Data Engineering Pipeline  
**Dataset:** Olist Brazilian E-commerce Dataset  
**Workflow:** Manual and non-automated  
**Current Progress:** Days 1–9 completed; Day 10 in progress  
**Final Goal:** Complete the SQL analysis, Power BI dashboard, documentation, and final project review.
