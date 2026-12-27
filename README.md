# Retail Sales Data Engineering Pipeline

A hands-on retail data engineering project using the Olist e-commerce
dataset. The project covers data ingestion, exploration, cleaning,
validation, MySQL integration, SQL analysis, and business reporting.

## Project goals

-   Load and explore the Olist datasets using Python and Pandas.
-   Clean and validate the datasets while preserving the original raw
    data.
-   Store the cleaned datasets in MySQL.
-   Use SQL to query, join, aggregate, and analyze the data.
-   Build business insights and visual reports using Power BI.
-   Document the work and version-control the project with Git and
    GitHub.

## Technology stack

-   Python
-   Pandas
-   Jupyter Notebook in Visual Studio Code
-   MySQL Server and MySQL Workbench
-   SQLAlchemy and PyMySQL
-   Git and GitHub
-   Power BI

The workflow is intentionally manual and non-automated. No orchestration
or scheduled pipeline framework is used.

## Dataset

The project uses these nine Olist CSV datasets:

1.  `categories.csv`
2.  `customers.csv`
3.  `geolocations.csv`
4.  `older_reviews.csv`
5.  `order_items.csv`
6.  `order_payments.csv`
7.  `orders.csv`
8.  `products.csv`
9.  `sellers.csv`

## Progress

  -----------------------------------------------------------------------
  Day                     Work completed          Status
  ----------------------- ----------------------- -----------------------
  Day 1                   Data ingestion: loaded  Complete
                          the nine CSV datasets   
                          into Pandas and         
                          inspected their         
                          structure.              

  Day 2                   Data exploration:       Complete
                          examined columns, data  
                          types, summaries,       
                          missing values, unique  
                          values, and             
                          distributions.          

  Day 3                   Data cleaning: cleaned  Complete
                          the datasets, handled   
                          data types and missing  
                          values, and saved       
                          cleaned CSV files       
                          separately from raw     
                          data.                   

  Day 4                   Data validation:        Complete
                          checked nulls,          
                          duplicates, data types, 
                          key uniqueness, valid   
                          values, and             
                          raw-versus-cleaned      
                          dataset sizes.          

  Day 5                   MySQL integration:      Complete
                          prepared the cleaned    
                          datasets for storage in 
                          the MySQL database      
                          `retail_pipeline_db`    
                          using Python,           
                          SQLAlchemy, and         
                          PyMySQL.                

  Day 6                   SQL fundamentals:       Complete
                          practised SELECT,       
                          WHERE, ORDER BY, LIMIT, 
                          aggregate functions,    
                          GROUP BY, and           
                          percentage              
                          calculations.           

  Day 7                   SQL JOINs: practised    Complete
                          INNER JOIN, LEFT JOIN,  
                          multi-table joins,      
                          revenue by customer     
                          city, average review    
                          score by order status,  
                          and top customers by    
                          payment value.          

  Day 8 onward            Continue SQL analysis,  Planned
                          then develop Power BI   
                          reporting and project   
                          documentation.          
  -----------------------------------------------------------------------

## SQL topics practised

-   Selecting and filtering records with `SELECT` and `WHERE`
-   Sorting and limiting results with `ORDER BY` and `LIMIT`
-   Aggregations with `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`
-   Grouping records with `GROUP BY`
-   Calculating percentages
-   Combining tables with `INNER JOIN` and `LEFT JOIN`
-   Joining multiple related tables
-   Business analysis using customer, order, payment, product, seller,
    and review data

## Repository structure

The project currently uses the following main folders and file:

``` text
retail-sales-data-pipeline/
├── notebooks/
├── src/
├── requirements.txt
├── .gitignore
└── README.md
```

Additional data folders or files may be present locally. Raw and cleaned
datasets, database credentials, passwords, and other secrets should not
be committed to GitHub.

## Notes

-   Raw source data should remain separate from cleaned data.
-   Missing values should be handled according to their meaning;
    meaningful missing values should not be filled arbitrarily.
-   SQL table and column names should be checked against the actual
    MySQL schema before running queries.
-   The MySQL database used in the current project work is
    `retail_pipeline_db`.

## Current status

**Days 1--7 completed.** The next phase is to continue SQL-based
business analysis and then build the Power BI report.
