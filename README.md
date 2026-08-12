# 🛒 Superstore Sales Data Analytics & ETL Pipeline

An end-to-end Data Engineering and SQL Analytics pipeline that processes multi-category retail transactions, computes high-impact business metrics, analyzes regional performance, and surfaces profitability/sales drivers.

---

## 📌 Executive Summary

Modern retail organizations rely heavily on granular transactional analytics to balance inventory, optimize logistics, and target profitable customer segments. This project establishes an automated ETL pipeline that extracts raw Superstore transactional data, cleans and standardizes schema headers, loads data programmatically into a PostgreSQL database, and performs high-level relational SQL analytics to uncover trends across regions, states, product categories, ship modes, and customer segments.

---

## 🏗️ Architecture & Pipeline Workflow

[ Raw Superstore CSV Data ] -> [ Cleaning & Header Standardization (Pandas) ] -> [ PostgreSQL Ingestion (SQLAlchemy) ] -> [ Relational SQL Analytics & Insights ]

1. Data Extraction: Ingest raw store sales data containing order records, customer demographics, product categories, and financial sales metrics.
2. Data Preprocessing & Cleaning: Convert schema headers to unified lower_snake_case for relational database compatibility.
3. Automated ETL Database Ingestion: Programmatically write cleaned transactional records to PostgreSQL (superstore_sales_data table) using SQLAlchemy.
4. SQL Business Analytics: Execute targeted PostgreSQL queries to synthesize key metrics (Total Orders, Total Items Sold, Top/Bottom States, Region-wise Performance, and Category Breakdowns).

---

## 📊 Data Dictionary

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| row_id | Integer | Unique identifier for each record row |
| order_id | Varchar | Unique order transaction ID |
| order_date | Varchar / Date | Date when the order was placed |
| ship_date | Varchar / Date | Date when the order was shipped |
| ship_mode | Varchar | Shipping class (e.g., Standard Class, Second Class, Same Day) |
| customer_id | Varchar | Unique customer identification code |
| customer_name | Varchar | Name of the purchasing customer |
| segment | Varchar | Customer market segment (Consumer, Corporate, Home Office) |
| country | Varchar | Destination country |
| city | Varchar | Destination city |
| state | Varchar | Destination state |
| postal_code | Float / Int | Postal zip code |
| region | Varchar | Regional area (West, East, Central, South) |
| product_id | Varchar | Unique product identifier code |
| category | Varchar | Primary product category (Furniture, Office Supplies, Technology) |
| sub_category | Varchar | Detailed product classification (e.g., Chairs, Phones, Binders) |
| product_name | Varchar | Name and description of the item |
| sales | Float | Monetary value generated per line item |

---

## 🧹 Complete Python ETL Pipeline Script (etl_pipeline.py)

import pandas as pd
from sqlalchemy import create_engine

# 1. Database Connection Parameters
DB_USER = 'postgres'
DB_PASSWORD = 'your_password'
DB_HOST = 'localhost'
DB_PORT = '5432'
DB_NAME = 'superstore_db'

# Create Database Engine
engine = create_engine(f'postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}')

# 2. Extract Data
csv_file_path = 'Superstore_Cleaned.csv'
df = pd.read_csv(csv_file_path)

# 3. Clean & Standardize Headers (snake_case conversion)
df.columns = df.columns.str.lower().str.replace(' ', '_').str.replace('-', '_')

# 4. Ingest into PostgreSQL Database
df.to_sql('superstore_sales_data', engine, if_exists='replace', index=False)

print("Data Ingestion Completed Successfully into PostgreSQL!")

---

## 📈 All SQL Business Queries & Analytics (superstore_analysis.sql)

-- 1. Overall Business Performance Metrics
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(AVG(sales)::numeric, 2) AS avg_sales_per_item
FROM superstore_sales_data;

-- 2. Regional Sales & Order Breakdown
SELECT 
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- 3. Top 5 Revenue-Generating States
SELECT 
    state,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY state
ORDER BY total_sales DESC
LIMIT 5;

-- 4. Bottom 5 Lowest Performing States
SELECT 
    state,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY state
ORDER BY total_sales ASC
LIMIT 5;

-- 5. Sales Performance by Category & Sub-Category
SELECT 
    category,
    sub_category,
    COUNT(*) AS items_sold,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY category, sub_category
ORDER BY category, total_sales DESC;

-- 6. Customer Segment Performance
SELECT 
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY segment
ORDER BY total_sales DESC;

-- 7. Fulfillment Class Preference (Ship Mode)
SELECT 
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY ship_mode
ORDER BY total_orders DESC;

-- 8. Yearly Revenue Trend
SELECT 
    EXTRACT(YEAR FROM TO_DATE(order_date, 'dd-mm-yyyy')) AS sales_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore_sales_data
GROUP BY sales_year
ORDER BY sales_year ASC;

---

## 🔍 Major Business Insights

| Metric / Dimension | Analytical Insight | Strategic Business Application |
| :--- | :--- | :--- |
| **Top Performing Region** | **West Region** leads in both total orders and total sales volume, closely followed by the **East Region**. | Prioritize regional fulfillment center expansions and stock availability in West/East hubs. |
| **State Anchors** | **California** and **New York** generate the vast majority of total sales revenue. | Direct key marketing campaigns and strategic supply chain partnerships toward top state drivers. |
| **Product Catalysts** | **Phones** (Technology) and **Chairs** (Furniture) generate the highest individual sub-category revenue. | Maintain high safety stock levels for top-selling product lines to prevent stockouts. |

---

## 📁 Project Structure

├── Superstore_Cleaned.csv         # Processed raw transaction dataset
├── superstore_pipeline.py         # Automated ETL & PostgreSQL database ingestion script
├── Superstore_Analysis.ipynb      # EDA and Visualizations notebook
├── superstore_analysis.sql        # Core SQL analytics queries
└── README.md                       # Comprehensive project documentation

---

## 🚀 How to Run

### Prerequisites
- Python 3.10+
- PostgreSQL Server & pgAdmin 4
- Required Python Libraries: pandas, sqlalchemy, psycopg2, matplotlib

### Execution Steps

1. Clone the Repository:
   git clone <your-repository-url>
   cd superstore-analytics-pipeline

2. Install Required Libraries:
   pip install pandas sqlalchemy psycopg2 matplotlib

3. Configure & Run Data Ingestion Pipeline:
   python superstore_pipeline.py

4. Execute Analytical SQL Queries:
   Open superstore_analysis.sql in pgAdmin or psql client and run the queries against superstore_sales_data.

---

## 📄 License
This project is open-source and released under the MIT License.
