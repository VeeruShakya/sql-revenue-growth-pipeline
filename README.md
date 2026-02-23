# E-Commerce Sales Data Audit & Growth Pipeline

## 📌 Project Overview
This project features a fully automated PostgreSQL data pipeline designed to clean raw, unstructured e-commerce sales data and generate actionable performance metrics. It transforms messy database exports into a production-ready dataset, optimized for business intelligence dashboards.

## 🎯 Business Problem Solved
E-commerce brands and agencies often struggle with poor data hygiene, which destroys the accuracy of their financial reporting. Common issues include:
* Unstandardized data entry (invisible spaces, mixed capitalization).
* Missing or `NULL` financial values that break revenue calculations.
* A lack of automated visibility into day-over-day sales agent performance and momentum.

## 🛠️ The Solution
I engineered a two-phase SQL architecture utilizing chained Common Table Expressions (CTEs) to audit and analyze the data in a single script:

1. **The Data Staging Engine:** Cleanses text formatting (`TRIM`, `LOWER`) and safely casts/imputes missing numeric data (`COALESCE`, `::INTEGER`) to prevent database errors.
2. **The Analytics Engine:** Leverages advanced Window Functions to calculate grand totals per agent, rank their individual sales performance (`DENSE_RANK`), and calculate chronological, day-over-day revenue growth (`LAG`).

## 🧠 Core Technical Skills Demonstrated
* **Database:** PostgreSQL
* **Data Cleaning & Imputation:** `COALESCE`, `CAST`, `TRIM`, `LOWER`
* **Advanced Window Functions:** `PARTITION BY`, `ORDER BY`
* **Time-Series Analytics:** `LAG`
* **Query Architecture:** Chained CTEs for modular, readable code

## 🚀 View the Code
The complete, commented pipeline script is available in the `agency_sales_audit.sql` file in this repository.
