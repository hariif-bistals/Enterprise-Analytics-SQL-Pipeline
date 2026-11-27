# Enterprise Analytics Data Pipeline: Medallion Architecture (SQL Server)

A production-grade SQL Server data engineering project demonstrating clean data transformation, multi-table relational joins, advanced T-SQL functions, and professional data governance across global enterprise datasets (including Apple, Dangote, Microsoft, and Tesla).

## 🚀 Project Overview
This project implements the **Silver Layer** of a Medallion Architecture. It transitions raw transactional data into a clean, structured, and enriched dataset ready for executive reporting and Business Intelligence tools like Tableau.

## 🛠️ Tech Stack & Skills
* **Database:** Microsoft SQL Server (T-SQL)
* **Architecture:** Medallion Architecture (Bronze $\rightarrow$ Silver)
* **Data Cleaning:** `ISNULL()` handling for missing values
* **Advanced T-SQL:** Multi-table `LEFT JOIN`s, Window Functions (`OVER (PARTITION BY)`), `CASE WHEN` tiering, and `ROW_NUMBER()` ranking
* **Governance & Branding:** Embedded developer watermarking

## 📊 Key Transformations & Features
1. **Relational Integration:** Joined `silver.sales_transactions` with `silver.companies` and `silver.customers` to establish full referential context.
2. **Data Cleaning:** Dynamically replaced missing `payment_method` nulls with `'Value NOT Found'` to ensure zero data gaps in reporting.
3. **Business Intelligence Logic:** 
   * Calculated total orders, total revenue, and average revenue per company using window aggregates.
   * Categorized transactions into dynamic tiers using `CASE WHEN` logic (`High Value`, `Standard`, `Zero Value`).
4. **Developer Watermark:** Stamped every record with a custom signature (`Developed and Cleaned By Hariif BISTALs`) for pipeline ownership and branding.

## 📂 Repository Structure
* `silver_sales_pipeline.sql` - The core end-to-end T-SQL transformation and reporting scr ipt.
