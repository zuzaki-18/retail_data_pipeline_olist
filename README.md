# Retail Sales Data Engineering Pipeline

**Project:** Retail Sales Data Engineering Pipeline  
**Dataset:** Olist Brazilian E-Commerce Public Dataset  
**Database:** `retail_pipeline_db`  
**Project status:** Development completed; 
**Completion target:** December 31, 2026

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Context](#2-business-context)
3. [Project Objectives](#3-project-objectives)
4. [Technology Stack](#4-technology-stack)
5. [Dataset Description](#5-dataset-description)
6. [Project Architecture and Workflow](#6-project-architecture-and-workflow)
7. [Repository Structure](#7-repository-structure)
8. [Implementation Details](#8-implementation-details)
9. [MySQL Database Design](#9-mysql-database-design)
10. [SQL Analysis](#10-sql-analysis)
11. [Dashboard and Business Intelligence](#11-dashboard-and-business-intelligence)
12. [Data Quality and Validation](#12-data-quality-and-validation)
13. [How to Reproduce the Project](#13-how-to-reproduce-the-project)
14. [Installation and Setup](#14-installation-and-setup)
15. [Key Business Metrics](#15-key-business-metrics)
16. [Project Outcomes](#16-project-outcomes)
17. [Limitations and Considerations](#17-limitations-and-considerations)
18. [Future Improvements](#18-future-improvements)

---

## 1. Project Overview

The **Retail Sales Data Engineering Pipeline** is an end-to-end data engineering and analytics project built using the Olist Brazilian E-Commerce Public Dataset.

The project demonstrates a practical workflow for working with raw retail and e-commerce data. It begins with ingesting multiple CSV datasets, followed by data exploration, cleaning, transformation and validation using Python and Pandas. The cleaned datasets are then loaded into a MySQL relational database, where SQL is used to perform data analysis and answer business questions.

The final stage focuses on presenting business information through a retail sales analytics dashboard.

The project brings together data preparation, database integration, SQL querying, business analysis, dashboard development and project documentation in one workflow.

### Project workflow at a glance

```text
Olist CSV Datasets
        |
        v
Python and Pandas
        |
        v
Data Ingestion
        |
        v
Data Exploration
        |
        v
Data Cleaning and Transformation
        |
        v
Data Validation
        |
        v
Cleaned Datasets
        |
        v
MySQL Database
(retail_pipeline_db)
        |
        v
SQL Business Analysis
(MySQL Workbench)
        |
        v
Retail Sales Analytics Dashboard
        |
        v
Business Insights and Reporting
```

---

## 2. Business Context

E-commerce businesses generate data across several operational areas, including customers, orders, products, sellers, payments, delivery and customer reviews.

These datasets are related, but they are stored in separate tables and may have different levels of detail. For example:

- An order can contain multiple order items.
- An order can have multiple payment records.
- A product can appear in many order items.
- A seller can fulfil many order items.
- Customer reviews are associated with orders and may require careful handling when more than one review record exists.

Analysing these datasets together requires appropriate data preparation, relational database design and aggregation logic.

This project uses the Olist dataset to explore these relationships and derive useful retail business metrics.

---

## 3. Project Objectives

The main objectives are:

1. Ingest multiple raw CSV datasets using Python.
2. Understand dataset structures, columns, data types and relationships.
3. Explore missing values, duplicates and data distributions.
4. Clean and transform data using Pandas.
5. Validate the quality and consistency of the cleaned datasets.
6. Store the cleaned datasets in a MySQL database.
7. Use SQL to query, join and aggregate data across related tables.
8. Perform business analysis on orders, revenue, products, payments, delivery and reviews.
9. Create a dashboard to communicate important business metrics.
10. Maintain project code, SQL scripts and documentation in Git and GitHub.

---

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data ingestion and preparation |
| Pandas | Data exploration, cleaning, transformation and validation |
| Jupyter Notebook | Interactive Python development |
| Visual Studio Code | Development environment |
| MySQL Server | Relational database |
| MySQL Workbench | Database management and SQL analysis |
| SQLAlchemy | Python-to-MySQL database connectivity |
| PyMySQL | MySQL database driver for Python |
| Power BI | Business intelligence and report development |
| Julius AI | AI-assisted data analysis and dashboard generation |
| Git | Version control |
| GitHub | Source code hosting and project publication |

**Environment note:** The Python development environment used for this project is the existing virtual environment named `surya1`. Power BI Desktop is used on the Windows installation in the dual-boot system. Python and database development can also be performed in the Ubuntu environment.

The dashboard section should describe the final dashboard tool and export formats actually included in the `reports/` directory.

---

## 5. Dataset Description

The project uses nine CSV files from the Olist Brazilian E-Commerce Public Dataset.

| No. | Dataset file | Description |
|---:|---|---|
| 1 | `categories.csv` | Product category names and category translation information |
| 2 | `customers.csv` | Customer identifiers and customer location information |
| 3 | `geolocations.csv` | Geographic information associated with postal-code prefixes |
| 4 | `older_reviews.csv` | Customer review scores, comments and review timestamps |
| 5 | `order_items.csv` | Products, sellers, item prices and freight values associated with orders |
| 6 | `order_payments.csv` | Payment types, payment values and instalment information |
| 7 | `orders.csv` | Order status and order-related timestamps |
| 8 | `products.csv` | Product identifiers and product attributes |
| 9 | `sellers.csv` | Seller identifiers and seller location information |

### Important dataset naming note

The review source file used in this project is named `older_reviews.csv`. The corresponding DataFrame and database table are referred to as `older_reviews` in the project workflow.

The source file `geolocations.csv` is represented by the Python DataFrame `geolocation` in the implementation. The database table mapping may use the plural name `geolocations`.

Use the actual names in the project files and database when running queries.

### Main data entities

- **Customers:** Customer information and location.
- **Orders:** Order status and lifecycle timestamps.
- **Order items:** Products and sellers associated with each order.
- **Payments:** Payment method, value and instalment details.
- **Products:** Product attributes and category information.
- **Sellers:** Seller information and location.
- **Reviews:** Customer feedback and review scores.
- **Categories:** Product category lookup and translation.
- **Geolocations:** Geographic reference information.

---

## 6. Project Architecture and Workflow

The project is organised into the following stages.

### Stage 1: Data ingestion

The raw CSV datasets are loaded into Pandas DataFrames.

The initial ingestion process includes:

- Reading the CSV files.
- Checking the first and last records.
- Inspecting dataset dimensions.
- Listing column names.
- Reviewing data types.
- Inspecting DataFrame information.

The raw source data is kept separate from the cleaned working data to preserve the original input.

### Stage 2: Data exploration

The datasets are explored to understand their structure and identify data-quality issues.

Exploration includes:

- Row and column counts.
- Column data types.
- Summary statistics.
- Missing-value counts.
- Missing-value percentages.
- Unique values and distinct-value counts.
- Frequency distributions of categorical fields.
- Potential primary keys and relationships between tables.

Pandas methods used include:

```python
df.head()
df.tail()
df.shape
df.columns
df.info()
df.describe()
df.isnull().sum()
df.isnull().mean()
df.unique()
df.nunique()
df.value_counts()
```

The exact method is applied to the relevant Series or DataFrame.

### Stage 3: Data cleaning and transformation

The cleaning process is performed with attention to the meaning of each column.

Activities include:

- Reviewing missing values.
- Checking duplicate records.
- Converting applicable date and timestamp columns.
- Checking numerical and categorical data types.
- Preserving meaningful null values.
- Saving cleaned datasets separately from raw data.

Date columns in the orders dataset include:

- `order_purchase_timestamp`
- `order_approved_at`
- `order_delivered_carrier_date`
- `order_delivered_customer_date`
- `order_estimated_delivery_date`

Missing delivery dates are not automatically replaced because an order may not have been delivered.

Missing product attributes are not filled with invented values. Values should only be inferred when there is a reliable business rule or source.

### Stage 4: Data validation

After cleaning, the datasets are checked to confirm that the transformations have not introduced unexpected issues.

Validation includes:

- Missing-value checks.
- Duplicate-row checks.
- Data-type checks.
- Key uniqueness checks where applicable.
- Valid-value checks.
- Review-score range checks.
- Order-status checks.
- Comparison of raw and cleaned dataset dimensions.

Validation should respect the grain of each table. For example, `order_id` is expected to repeat in tables such as `order_items` and `order_payments`.

### Stage 5: MySQL integration

The cleaned Pandas DataFrames are loaded into the MySQL database:

```text
retail_pipeline_db
```

Python database connectivity uses SQLAlchemy and PyMySQL.

The cleaned datasets are exported to their corresponding MySQL tables. Database credentials should be supplied securely and must not be committed to GitHub.

### Stage 6: SQL analysis

SQL scripts are developed and executed in MySQL Workbench.

The analysis covers:

- Basic filtering and sorting.
- Aggregations.
- Grouping.
- Conditional calculations.
- Joins between related tables.
- Subqueries.
- Date-based analysis.
- Business metrics and comparisons.

### Stage 7: Dashboard development

The prepared data is used to create a retail sales analytics dashboard.

The dashboard communicates order performance, revenue, payment behaviour, product performance, delivery performance and customer review information.

### Stage 8: Documentation and version control

The project files, notebooks, SQL scripts and dashboard deliverables are organised in the repository. Git is used to track changes and GitHub is used to publish the project.

---

## 7. Repository Structure

The recommended repository structure is:

```text
retail-sales-data-pipeline/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   ├── 01_data_ingestion.ipynb
│   ├── 02_data_exploration.ipynb
│   ├── 03_data_cleaning.ipynb
│   ├── 04_data_validation.ipynb
│   └── 05_mysql_data_export.ipynb
│
├── sql/
│   ├── day_06_sql_fundamentals.sql
│   ├── day_07_sql_joins.sql
│   ├── day_08_advanced_sql.sql
│   ├── day_09_business_analysis.sql
│   └── day_10_final_business_analysis.sql
│
├── reports/
│   ├── Retail_Sales_Analysis.pbix
│   ├── Retail_Sales_Analysis.pdf
│   └── Retail_Sales_Analysis.html
│
├── src/
│
├── .gitignore
├── requirements.txt
└── README.md
```

This is a suggested structure. Keep only the folders and files that actually exist in the final repository. For example, include the `.pbix`, PDF or HTML file only if that deliverable has actually been created and is intended for publication.

Avoid committing large raw datasets if repository size or dataset redistribution restrictions make that unsuitable. If data files are excluded, document where the original dataset can be obtained and how the expected folder structure should be recreated.

---

## 8. Implementation Details

### 8.1 Python and Pandas

Python and Pandas are used for the initial data engineering stages.

The work includes:

- Loading the source datasets.
- Exploring the contents and structure.
- Identifying missing and duplicate records.
- Converting date columns.
- Preparing cleaned datasets.
- Validating the output.
- Exporting cleaned DataFrames to MySQL.

### 8.2 DataFrame naming

The project uses the following DataFrame names:

```python
categories
customers
geolocation
older_reviews
order_items
order_payments
orders
products
sellers
```

The `geolocation` DataFrame is singular, while the source CSV file is `geolocations.csv`.

### 8.3 MySQL export

The cleaned DataFrames are mapped to database tables in the `retail_pipeline_db` database.

The intended table mapping is:

| Python DataFrame | Database table |
|---|---|
| `categories` | `categories` |
| `customers` | `customers` |
| `geolocation` | `geolocations` |
| `older_reviews` | `older_reviews` |
| `order_items` | `order_items` |
| `order_payments` | `order_payments` |
| `orders` | `orders` |
| `products` | `products` |
| `sellers` | `sellers` |

Verify the actual table names in MySQL Workbench before running SQL scripts.

---

## 9. MySQL Database Design

### Database name

```sql
retail_pipeline_db
```

### Tables

The database contains the project datasets as relational tables:

```text
categories
customers
geolocations
older_reviews
order_items
order_payments
orders
products
sellers
```

### Important relationships

The expected logical relationships include:

| Parent table | Related table | Key |
|---|---|---|
| customers | orders | `customer_id` |
| orders | order_items | `order_id` |
| orders | order_payments | `order_id` |
| orders | older_reviews | `order_id` |
| products | order_items | `product_id` |
| sellers | order_items | `seller_id` |
| products | categories | Verified category key/name mapping |

The exact cardinality and uniqueness of each relationship should be confirmed from the loaded data.

### Relationship and aggregation considerations

Several tables have different levels of detail.

- `orders` generally has one record per order.
- `order_items` can contain multiple rows per order.
- `order_payments` can contain multiple payment records per order.
- `older_reviews` may contain multiple review records associated with an order.

Joining these tables directly can multiply rows and inflate totals.

For accurate analysis:

1. Count orders using distinct order identifiers when analysing orders across joined tables.
2. Aggregate payment values at the appropriate level before combining them with other fact tables.
3. Calculate item-level revenue from the item table when the analysis is product-based.
4. Do not assign the full payment value of an order to every item in that order.
5. Validate joined results against the original fact tables.

---

## 10. SQL Analysis

All SQL analysis is performed using MySQL Workbench and stored in the `sql/` directory.

### Day 6: SQL fundamentals

Topics covered:

- `SELECT`
- `LIMIT`
- `WHERE`
- `ORDER BY`
- `DESC`
- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `GROUP BY`
- Percentage calculations

### Day 7: SQL joins

Topics covered:

- `INNER JOIN`
- `LEFT JOIN`
- Joining multiple related tables.
- Revenue analysis by customer city.
- Review analysis by order status.
- Customer-level order analysis.

### Day 8: Advanced SQL

Topics covered:

- `CASE WHEN`
- `DISTINCT`
- `HAVING`
- Subqueries.
- Conditional aggregation.
- Business-oriented query logic.

### Day 9: Advanced business analysis

Topics covered:

- `YEAR()`
- `MONTH()`
- `DATEDIFF()`
- Distinct order counting.
- Order frequency.
- Yearly payment revenue.
- Payment contribution.
- Delivery-time categorisation.
- Order-status percentages.

### Day 10: Final business analysis

The final SQL analysis covers:

1. Orders by status.
2. Order cancellation percentage.
3. Monthly order trend for 2018.
4. Overall payment analysis.
5. Monthly revenue.
6. Revenue by payment type.
7. Top 10 cities by revenue.
8. Top 10 product categories by sales revenue.
9. Average delivery time.
10. Average review score by order status.

The SQL scripts are intended to provide reusable records of the database analysis performed during the project.

---

## 11. Dashboard and Business Intelligence

The dashboard is designed to communicate the results of the retail sales analysis.

### Dashboard objectives

- Provide a high-level view of order and sales performance.
- Show revenue trends over time.
- Compare performance across cities and product categories.
- Understand payment behaviour.
- Monitor delivery performance.
- Present customer review information.

### Recommended dashboard sections

#### A. KPI overview

Recommended KPI cards:

- Total Orders.
- Total Recorded Payment Value.
- Delivered Orders.
- Cancelled Orders.
- Cancellation Rate.
- Average Order Value.
- Total Products Sold.
- Average Review Score.

#### B. Sales performance

Recommended visuals:

- Monthly revenue trend.
- Monthly order trend.
- Revenue by customer city.
- Revenue by payment type.
- Payment instalment distribution.

#### C. Order performance

Recommended visuals:

- Orders by status.
- Average delivery time.
- Actual versus estimated delivery performance.
- Early, on-time and late delivery distribution, where the required dates are available.

#### D. Product performance

Recommended visuals:

- Top 10 product categories by revenue.
- Top products by item count.
- Category-level item and revenue comparison.

#### E. Customer experience

Recommended visuals:

- Average review score.
- Review-score distribution.
- Review score by order status, where the relationship and aggregation are valid.

#### F. Interactive filters

Recommended slicers or filters:

- Purchase date.
- Order status.
- Customer city.
- Payment type.
- Product category.

### Dashboard calculation considerations

**Total recorded payment value** should be calculated from the payment table and clearly labelled as such.

**Product sales value** should be calculated from item-level price values. Freight should be shown separately or explicitly included in the metric definition.

**Average order value** should use a clearly defined denominator. For example, total recorded payment value divided by the distinct number of orders with payment records.

**Total products sold** should be based on the number of order-item records when each row represents one item. If a separate quantity field exists in the actual schema, use the appropriate quantity calculation instead.

**Average delivery time** should include only records with valid purchase and actual customer delivery timestamps.

**Review score** should be calculated from valid review scores, with the treatment of multiple reviews per order documented.

### Dashboard deliverables

Store the final dashboard files in the `reports/` folder.

Possible deliverables include:

- Power BI `.pbix` report, if included.
- PDF export.
- HTML export.
- Supporting dashboard screenshots, if useful.

An HTML or PDF export is not equivalent to an editable Power BI `.pbix` file.

---

## 12. Data Quality and Validation

Data quality is considered throughout the workflow rather than only at the end.

### Checks performed

- Dataset dimensions and column structure.
- Missing-value counts and percentages.
- Duplicate-row checks.
- Data-type checks.
- Key uniqueness checks where applicable.
- Date and timestamp conversion checks.
- Review-score range checks.
- Order-status inspection.
- Raw and cleaned dataset comparison.

### Business-rule considerations

- A missing delivery timestamp may be valid for an order that has not been delivered.
- A missing product attribute should not be replaced with an invented value.
- Review scores should be checked against the expected 1–5 scale.
- Multiple payment rows should not be counted as multiple orders.
- Multiple item rows should not be counted as multiple orders.
- Orders without actual delivery timestamps should not be included in actual delivery-duration calculations.

### Validation between SQL and dashboard

The dashboard should be checked against the corresponding MySQL queries.

Important comparisons include:

- Distinct total orders.
- Delivered and cancelled order counts.
- Cancellation rate.
- Total payment value.
- Monthly payment value.
- Payment-type contribution.
- City-level revenue.
- Product-category sales.
- Average delivery duration.
- Average review score.

Any difference should be investigated before the metric is presented as final.

---

## 13. How to Reproduce the Project

The following sequence describes the project workflow.

1. Obtain the Olist Brazilian E-Commerce Public Dataset.
2. Place the source CSV files in the raw data directory.
3. Open the project in Visual Studio Code.
4. Activate the Python virtual environment.
5. Run the notebooks in the intended order.
6. Inspect the cleaned datasets and validation outputs.
7. Start MySQL Server.
8. Create or select the `retail_pipeline_db` database.
9. Configure the database connection securely.
10. Run the Python export notebook to load the cleaned datasets.
11. Open MySQL Workbench and verify the tables.
12. Execute the SQL scripts in the `sql/` directory.
13. Open the dashboard deliverable in its supported application or viewer.
14. Compare the dashboard metrics with the SQL results.

The precise file names and execution order should match the notebooks and scripts actually committed to the repository.

---

## 14. Installation and Setup

### Prerequisites

- Python installed.
- Visual Studio Code.
- Jupyter Notebook support.
- MySQL Server.
- MySQL Workbench.
- Git.
- Power BI Desktop, if using the Power BI report.

### Clone the repository

```bash
git clone https://github.com/zuzaki-18/retail_data_pipeline_olist.git
cd retail_data_pipeline_olist
```

### Create or activate the Python environment

If the existing `surya1` environment is already configured, activate that environment rather than creating an unnecessary replacement.

Example activation on Ubuntu:

```bash
source surya1/bin/activate
```

The command may differ depending on where the environment is stored.

### Install Python dependencies

If a `requirements.txt` file is provided:

```bash
pip install -r requirements.txt
```

The project uses Python libraries for data processing and MySQL connectivity, including:

```text
pandas
jupyter
sqlalchemy
pymysql
```

The actual `requirements.txt` should reflect the versions and packages used in the project.

### Configure MySQL

1. Start MySQL Server.
2. Open MySQL Workbench.
3. Connect using your configured MySQL account.
4. Create or select the database:

```sql
CREATE DATABASE IF NOT EXISTS retail_pipeline_db;
```

5. Configure the Python database connection using secure credentials.
6. Run the export notebook.
7. Verify the loaded tables:

```sql
USE retail_pipeline_db;

SHOW TABLES;
```

**Security:** Never place a real database password in a notebook, SQL file, README, screenshot or Git commit. Use environment variables or another local secret-management approach.

---

## 15. Key Business Metrics

The following definitions should be used consistently across SQL and dashboard reporting.

| Metric | Definition |
|---|---|
| Total Orders | Distinct count of order IDs |
| Delivered Orders | Distinct count of orders with delivered status |
| Cancelled Orders | Distinct count of orders with cancelled status |
| Cancellation Rate | Cancelled orders divided by total orders |
| Total Recorded Payment Value | Sum of `payment_value` in the payment table |
| Average Order Value | Recorded payment value divided by distinct orders with payment records |
| Products Sold | Count of order-item rows, if each row represents one item |
| Average Review Score | Average of valid review scores |
| Average Delivery Days | Average difference between purchase and actual customer delivery timestamps |

These metrics should be interpreted using the relevant filters and date ranges. Their SQL and dashboard implementations should use consistent definitions.

---

## 16. Project Outcomes

The project brings together the following practical capabilities:

### Data engineering

- Working with multiple related CSV datasets.
- Loading and inspecting structured data.
- Cleaning and transforming data.
- Preserving raw and cleaned data separately.
- Validating data quality.
- Loading cleaned datasets into a relational database.

### Database and SQL

- Working with MySQL Server and MySQL Workbench.
- Querying relational tables.
- Applying joins and aggregations.
- Using subqueries and conditional logic.
- Calculating business metrics.
- Analysing date-based trends.

### Business intelligence

- Defining business KPIs.
- Analysing retail sales and order performance.
- Comparing cities, categories and payment types.
- Communicating analytical results through dashboard visuals.

### Development practices

- Organising notebooks and SQL scripts.
- Maintaining project documentation.
- Using Git for version control.
- Publishing the project through GitHub.

---

## 17. Limitations and Considerations

1. The project uses a historical public e-commerce dataset and does not represent a live retail transaction system.
2. The workflow is manually executed. It does not include scheduled orchestration or automated recurring ingestion.
3. The correctness of business metrics depends on the quality and grain of the source tables.
4. Payment value and item-level sales value are different measures and should not be treated as interchangeable.
5. Multiple one-to-many relationships can cause duplicated totals if joins are not handled carefully.
6. Missing delivery timestamps may represent orders that were not delivered or whose delivery information is unavailable.
7. Category-level analysis depends on the correctness of the category mapping.
8. Dashboard export formats may not preserve all interactive functionality.
9. The final repository should include only files that are safe and appropriate to publish.

---

## 18. Future Improvements

The current project focuses on a manually executed data engineering and analytics workflow. Possible future enhancements include:

- Improving database constraints and indexing.
- Adding reusable data-quality checks.
- Improving error handling in the database export process.
- Adding more detailed customer and seller performance analysis.
- Improving dashboard navigation and report usability.
- Adding additional validation between SQL and dashboard calculations.
- Introducing automated orchestration in a future, separately scoped version of the project.

These are possible extensions and are not part of the completed project scope.

---

## Author and Repository

**GitHub repository:**  
[https://github.com/zuzaki-18/retail_data_pipeline_olist](https://github.com/zuzaki-18/retail_data_pipeline_olist)

**Project name:** Retail Sales Data Engineering Pipeline  
**Database:** `retail_pipeline_db`  
**Dataset:** Olist Brazilian E-Commerce Public Dataset  
**Project completion target:** December 31, 2026

---

## Final Summary

The Retail Sales Data Engineering Pipeline demonstrates a complete practical workflow for preparing, storing, analysing and presenting retail e-commerce data.

Starting from nine raw CSV datasets, the project uses Python and Pandas for ingestion, exploration, cleaning and validation; MySQL for relational storage; SQL for business analysis; and dashboard tools for communicating the results.

The project provides practical experience across data engineering, relational databases, SQL analytics, business intelligence and version control.
