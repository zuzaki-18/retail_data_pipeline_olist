# Retail Sales Data Engineering Pipeline

## Project Overview

The Retail Sales Data Engineering Pipeline is a hands-on data engineering and analytics project built using the Olist Brazilian E-commerce Dataset.

The project transforms raw retail datasets into cleaned, validated, database-ready data and uses SQL to analyse orders, customers, payments, products, delivery performance, and customer reviews. The resulting data and analysis provide a foundation for business reporting in Power BI.

The workflow is manual and non-automated.

## Project Objectives

- Ingest and inspect multiple retail datasets.
- Explore data structures, data types, relationships, and data quality.
- Clean and validate datasets while preserving meaningful missing values.
- Load cleaned datasets into a MySQL database.
- Use SQL to combine datasets and perform business analysis.
- Develop a Power BI dashboard to communicate business insights.
- Maintain project files and documentation using Git and GitHub.

## Technology Stack

| Area | Technology |
|---|---|
| Programming language | Python |
| Data manipulation | Pandas |
| Python development environment | Jupyter Notebook in VS Code |
| Python environment | Existing virtual environment: `surya1` |
| Database | MySQL Server |
| Database management | MySQL Workbench |
| Python–MySQL connectivity | SQLAlchemy and PyMySQL |
| SQL development | MySQL Workbench |
| Version control | Git |
| Repository hosting | GitHub |
| Business intelligence and visualization | Power BI |

## Dataset

The project uses nine CSV datasets from the Olist Brazilian E-commerce Dataset:

| Dataset | Description |
|---|---|
| `categories.csv` | Product category information |
| `customers.csv` | Customer information |
| `geolocations.csv` | Geographical location information |
| `older_reviews.csv` | Customer review information |
| `order_items.csv` | Items included in orders |
| `order_payments.csv` | Order payment information |
| `orders.csv` | Order details and status |
| `products.csv` | Product information |
| `sellers.csv` | Seller information |

## Project Workflow and Implementation

### 1. Data Ingestion

- Loaded all nine CSV datasets into Pandas DataFrames.
- Inspected dataset samples, dimensions, columns, and data types.
- Reviewed dataset structures and kept raw source data separate from cleaned data.

### 2. Data Exploration

- Examined dataset structures and column information.
- Analysed missing-value counts and percentages.
- Identified unique values and value distributions.
- Reviewed key fields and potential relationships between datasets.

### 3. Data Cleaning

- Cleaned datasets individually.
- Examined missing values and duplicate records.
- Converted relevant date columns to datetime data types.
- Preserved meaningful missing values where values could not be reliably inferred.
- Saved cleaned datasets separately from raw source files.

### 4. Data Validation

- Checked missing values and duplicate records.
- Reviewed data types and key uniqueness.
- Examined valid ranges and business-rule consistency.
- Compared raw and cleaned dataset dimensions.

### 5. MySQL Database Integration

- Established Python-to-MySQL connectivity using SQLAlchemy and PyMySQL.
- Used Pandas `to_sql()` to load cleaned DataFrames into MySQL.
- Used the MySQL database named `retail_pipeline_db`.
- Prepared the stored datasets for SQL querying and business analysis.

### 6. SQL Fundamentals

Used MySQL Workbench to query and summarise the project data, including:

- Data retrieval and filtering with `SELECT`, `WHERE`, and `LIMIT`.
- Sorting with `ORDER BY`, `ASC`, and `DESC`.
- Aggregation with `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
- Grouped analysis using `GROUP BY`.
- Percentage calculations using subqueries.

### 7. SQL Joins

Combined related datasets to support multi-table analysis:

- `INNER JOIN` and `LEFT JOIN`.
- Orders and customers.
- Orders and payments.
- Orders and reviews.
- Order items, products, and sellers.
- Multi-table joins for customer, order, and payment analysis.
- Revenue by customer city.
- Average review score by order status.
- Customer payment-value analysis.

### 8. Advanced SQL Analysis

Applied advanced SQL features to categorise, filter, and analyse records:

- Conditional categorisation using `CASE WHEN`.
- Unique-value retrieval using `DISTINCT`.
- Group filtering using `HAVING`.
- Nested queries and subqueries.
- Customer order-frequency analysis.
- Payment analysis by payment type.
- Revenue analysis by customer city.

### 9. Date-Based and Business Analysis

Analysed order and payment activity over time and across customer groups:

- Yearly and monthly order counts.
- Monthly order trends.
- Delivery duration using date-difference calculations.
- Unique customer counts by city.
- Customer order frequency.
- Yearly payment revenue.
- Payment-type contribution percentages.
- Delivery-time categorisation.
- Order-status percentages.

### 10. Final SQL Business Analysis

Prepared SQL analysis for key retail business areas:

- Order counts by status.
- Order cancellation percentage.
- Monthly order trends for 2018.
- Overall payment revenue and payment-value statistics.
- Monthly revenue.
- Revenue and percentage contribution by payment type.
- Top 10 customer cities by revenue.
- Top 10 product categories by sales value.
- Average delivery time for delivered orders.
- Average review score by order status.

SQL analysis is written and executed in MySQL Workbench. The SQL scripts are maintained separately from the Python notebooks.

## Project Structure

The project keeps Python notebooks and SQL scripts in separate locations. The following is the intended organisation; existing project folders and filenames should be retained where they differ.

```text
retail-sales-data-pipeline/
│
├── notebooks/
│   └── Python and Pandas notebooks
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

## Database Information

- **Database system:** MySQL
- **Database name:** `retail_pipeline_db`
- **Python connectivity:** SQLAlchemy and PyMySQL
- **SQL environment:** MySQL Workbench

The cleaned datasets are loaded into MySQL for querying and analysis. SQL scripts are stored in the project's `sql` directory.

## Business Analysis Areas

| Business area | Analysis focus |
|---|---|
| Orders | Order volume, status, monthly trends, and cancellations |
| Customers | Customer distribution and order frequency |
| Payments | Total revenue, average payment, and payment-type contribution |
| Products | Product categories and sales value |
| Sellers | Seller information associated with order items |
| Delivery | Delivery duration and performance |
| Reviews | Review scores by order status |
| Geography | Customer-city distribution and revenue |

## Remaining Project Deliverables

- Develop the Power BI dashboard using the project data.
- Define and present relevant business KPIs.
- Complete final database and SQL result validation.
- Review the GitHub repository and project files.
- Finalise project documentation.
- Review the end-to-end workflow and prepare the project explanation.

## Project Scope

The project follows a manual, non-automated workflow and uses the agreed technology stack.

- Python and Pandas are used for data ingestion, exploration, cleaning, and validation.
- MySQL is used to store and query the cleaned datasets.
- MySQL Workbench is used to write and execute SQL scripts.
- Power BI is used for business reporting and visualisation.
- Git and GitHub are used for version control and project documentation.

Automated orchestration tools such as Airflow and additional platforms such as Databricks are outside the agreed project scope unless the scope is explicitly changed.

## GitHub Repository

[retail_data_pipeline_olist](https://github.com/zuzaki-18/retail_data_pipeline_olist)

## Project Deadline

**31 December 2026**

---

**Project:** Retail Sales Data Engineering Pipeline  
**Dataset:** Olist Brazilian E-commerce Dataset  
**Database:** `retail_pipeline_db`  
**Workflow:** Manual and non-automated  
**Implementation covered:** Data ingestion, exploration, cleaning, validation, MySQL integration, and SQL-based business analysis  
**Next deliverable:** Power BI dashboard and final project review
