📊 Sales Store Data Analysis using SQL
📌 Project Overview

This project focuses on analyzing retail sales transaction data using SQL to extract meaningful business insights. The dataset includes customer demographics, product details, purchase information, payment modes, and order status.

The project emphasizes data cleaning, structured analysis, and business-driven querying, making it suitable for real-world analytics use cases and portfolio demonstration.

```
📂 Project Folder Structure
Sales-Store-SQL-Analysis/
│
├── Schema/
│   └── Database schema and table structure documentation
│
├── Raw_Dataset/
│   └── Original sales dataset (CSV file)
│
├── SQL_Query/
│   └── SQL scripts for data loading, cleaning, and analysis
│
├── Business_Questions/
│   └── SQL queries mapped to specific business problems
│
├── Summary_Docs/
│   └── Executive summary and key insights documentation
│
└── Readme/
    └── Project README and supporting descriptions

```
🧱 Database Schema

Schema: dbo (SQL Server default)

Table: sales

The sales table represents transactional data with embedded customer and product attributes, forming a fact table with logical dimensions.

🛠️ Tech Stack

Database: SQL Server

Language: SQL

Techniques Used:

CTEs

Window Functions (ROW_NUMBER)

Aggregations & Grouping

CASE statements

PIVOT

Date & Time functions

Data Cleaning & Standardization

🧹 Data Cleaning Process

Removed duplicate transactions using ROW_NUMBER()

Corrected incorrect column names

Validated data types

Handled null and inconsistent values

Standardized categorical fields (gender, payment mode)

📈 Business Questions Answered

Top 5 most selling products by quantity

Products with highest cancellation frequency

Peak purchasing time of the day

Top 5 highest spending customers

Highest revenue generating product categories

Cancellation and return percentage by category

Most preferred payment mode

Purchasing behavior by age group

Monthly sales trend analysis

Gender-wise product category preference

📊 Key Insights

A small number of products contribute significantly to total sales volume

Certain product categories show higher cancellation and return rates

Afternoon and evening time slots record the highest purchases

Customers aged 26–35 generate the highest revenue

Credit Card is the most preferred payment mode


-- Some snapshots of the project work

<img width="786" height="321" alt="Screenshot 2026-01-29 221248" src="https://github.com/user-attachments/assets/daacab64-3b83-4134-b8d4-a0646f340f8b" />




<img width="856" height="439" alt="Screenshot 2026-01-29 221310" src="https://github.com/user-attachments/assets/f84c8701-f7ef-4d18-b90f-0940d6d21dfb" />




<img width="624" height="490" alt="Screenshot 2026-01-29 221344" src="https://github.com/user-attachments/assets/fc5a4c91-1068-44dc-9d31-35990288bf02" />




💼 Business Impact

Supports data-driven sales and marketing strategies

Helps optimize inventory and demand planning

Enables customer segmentation and personalization

Identifies operational improvement areas

🚀 How to Use This Project

Import the dataset from Raw_Dataset

Execute SQL scripts from SQL_Query

Review business logic in Business_Questions

Refer to Summary_Docs for insights and conclusions

Use Schema for database understanding

🔮 Future Enhancements

Convert to star schema with separate dimension tables

Integrate with Power BI for interactive dashboards

Automate data validation and quality checks

Add profit and cost-based analysis

📌 Author

Meenakshi Rajpurohit
Aspiring Data Analyst | SQL | Power BI | Python | Excel
