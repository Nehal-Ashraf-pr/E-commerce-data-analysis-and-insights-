# 📊 E-Commerce Data Analysis & Insights System

## 🔹 Project Overview
This project demonstrates an **end-to-end data analytics pipeline** for an e-commerce platform using real-world data.  
It covers **data ingestion (ETL), SQL-based analysis, and business intelligence reporting**.

The goal is to help stakeholders understand:
- Revenue performance
- Order trends
- Payment behavior
- Geographic contribution

---

## 🔹 Tech Stack
- **Python** (Pandas, pyodbc) – ETL pipeline  
- **SQL Server (SSMS)** – Data storage & analytics  
- **Power BI** – Interactive dashboard  
- **CSV (Olist Dataset)** – Raw data source  

---

## 🔹 Dataset
**Brazilian E-Commerce Public Dataset (Olist)**

- ~400K+ rows across multiple tables  
- Real-world e-commerce transactions  

**Tables used:**
- `customers`
- `orders`
- `order_items`
- `order_payments`
- `product_category_translation`

---

## 🔹 Data Pipeline (ETL)

**Steps:**
1. Ingested raw CSV files using Python (Pandas)
2. Cleaned and standardized timestamps and null values
3. Programmatically created tables in SQL Server
4. Loaded data using batch inserts
5. Validated ingestion using row counts and joins

📌 **Total rows ingested:** ~400K+

---

## 🔹 SQL Analysis
Authored **15+ optimized SQL queries** to compute key business metrics:
- Total Revenue
- Total Orders
- Average Order Value (AOV)
- Installment Adoption Rate
- Monthly & Yearly Revenue Trends
- Revenue by City
- Payment Method Distribution
- Delivery Performance Metrics
- Window functions for rankings & cumulative metrics

---

## 🔹 Power BI Dashboard
Designed an **interactive executive dashboard** featuring:

### Key KPIs
- Total Revenue
- Total Orders
- AOV
- Installment Rate %

### Visuals
- Monthly Revenue Trend
- Cumulative Revenue Growth
- Revenue by City (Top 10)
- Revenue by Payment Type
- Year-over-Year Revenue Growth

### Filters
- Order Month
- Customer State
- Payment Type

---

## Dashboard Overview
<img width="1204" height="681" alt="image" src="https://github.com/user-attachments/assets/5c4c275c-64ba-4d31-b624-23f82cd55b2f" />

## Revenue Trends
<img width="1024" height="586" alt="image" src="https://github.com/user-attachments/assets/2e9323fe-e1f0-46ef-b49f-da166864fd2e" />
<img width="1016" height="581" alt="image" src="https://github.com/user-attachments/assets/7b9fa953-0f7d-4748-9ac5-4c8ae1e6e0e2" />

## Payment Distribution
<img width="787" height="582" alt="image" src="https://github.com/user-attachments/assets/1f7b47ff-9dd0-43bc-97c0-0b039ea9311f" />

Business Insights
----------------

- Revenue shows strong **mid-year seasonality**
- **São Paulo and Rio de Janeiro** dominate total revenue
- **Credit cards contribute ~78%** of total revenue
- Installment payments are widely adopted (~49%)
- Growth accelerated from 2016 to 2017 and stabilized in 2018


🔹 Key Learnings
----------------

- Built a reusable Python ETL pipeline

- Handled SQL Server datetime edge cases using DATETIME2

- Applied advanced SQL window functions

- Designed business-focused Power BI dashboards

- Translated raw data into actionable insights

🔹 Future Enhancements
---------------------

- Customer segmentation (RFM analysis)

- Product category profitability analysis

- Predictive sales forecasting

- Integration with a cloud data warehouse

## 🔹 Author

- Nehal Ashraf Data Analyst 
- SQL | Python | Power BI
