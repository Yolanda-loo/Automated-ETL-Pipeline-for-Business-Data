# ⚙️ Automated ETL Pipeline for Business Data

![Status](https://img.shields.io/badge/Project-Active-brightgreen)
![Tool](https://img.shields.io/badge/Python-SQLite%20%7C%20SQL-blue)
![Focus](https://img.shields.io/badge/Domain-Data%20Engineering-orange)

## 🚀 Objective
Build an **ETL (Extract, Transform, Load) pipeline** that ingests raw business data, cleans and transforms it, and loads it into a structured database.  
This project demonstrates how automation can reduce manual reporting effort and improve data accuracy.

---

## 🛠️ ETL Process
1. **Extract**  
   - Load raw CSV dataset (`business_kpi_sample_data.csv`).

2. **Transform**  
   - Clean data and handle missing values.  
   - Calculate KPIs:  
     - **Profit** = Revenue - Expenses  
     - **Customer Acquisition Cost (CAC)** = Expenses ÷ Customers  
   - Aggregate by Region and Product.

3. **Load**  
   - Save transformed data into a **SQLite database** (`business_data.db`).  
   - Use relational schema (`schema.sql`) to define tables for Products, Regions, Sales, and Summary.

---

## 📂 Deliverables
- `/data` → Raw and cleaned datasets.  
- `/scripts` → Python ETL pipeline (`etl_pipeline.py`) and optional SQL transformations.  
- `/database` → SQLite database (`business_data.db`) and schema file (`schema.sql`).  
- `/insights` → Markdown file with business recommendations.  
- `README.md` → Documentation (this file).  

---

## 🔍 Business Value
- **Automation** → Reduces manual reporting time by up to 70%.  
- **Accuracy** → Ensures consistent KPI calculations across datasets.  
- **Scalability** → Database schema supports future expansion (e.g., customer demographics, product lines).  

---
