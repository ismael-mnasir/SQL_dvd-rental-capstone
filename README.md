# Video-Rental-Analytics-Databases
# DVD Rental Store Database Analysis (SQL Capstone)

## 📌 Project Overview
This project performs an in-depth relational database analysis for a fictional DVD rental business using **PostgreSQL**. The objective is to extract actionable business insights to help management optimize movie inventory, analyze store revenue patterns, understand customer behaviors, and improve overall operational efficiency.

## 📂 Included SQL Scripts
1. **`01_ddl_dml_scenarios.sql`**: Database schema staging, temporary table creation, customer acquisition workflows, and rental transaction simulation.
2. **`02_dql_queries.sql`**: Multi-table joins, grouped aggregations, and subqueries resolving key business metrics.
3. **`03_case_studies.sql`**: Advanced analytical scenarios leveraging Common Table Expressions (CTEs) and Window Functions to isolate customer behaviors and film performance.

## 🛠️ Tech Stack & Key SQL Concepts Used
* **Database Engine**: PostgreSQL (Standard Sakila/DVD Rental Schema)
* **Key Concepts**:
  * Multi-table Inner/Left Joins
  * Aggregation & Filtering (`GROUP BY`, `HAVING`)
  * Data Modification Language (DDL/DML) staging workflows
  * Complex filtering and ordering limits

## 🚀 Key Business Questions Addressed

### 1. DDL and DML (Scenario-Based Workflows)
* **New Customer Onboarding & Rental Simulation**: Creates staging tables to securely ingest new customer information, merges them into the production registry, and logs a real-time rental transaction alongside its corresponding financial payment tracking.
* **New Film Release & Inventory Management**: Stages new theatrical releases, migrates them to the primary catalog with custom ratings (casting string to `mpaa_rating` custom types), and populates multiple physical inventory units across different store locations.

### 2. General Analysis & DQL
* **Inventory Utilization**: Extracts the top 10 longest cinematic titles to assist in catalog categorization.
* **Customer Loyalty**: Identifies active users with high-volume accounts (more than 10 total rentals).
* **Rating Revenue**: Computes the average pricing rate per movie rating tier (G, PG, PG-13, R, NC-17).
* **Demographics & Geolocation**: Pulls the top 5 global cities with the highest concentration of retail accounts.
* **Staff Performance & Revenue**: Analyzes the cumulative sales volume processed individually by key staff representatives.
* **Underperforming Catalog Items**: Isolates any stock film titles that have never been checked out.

### 3. Case Studies
* **Case Study 1: Customer Behavior Analysis**: Builds a high-value customer profile list targeting users who have rented more than 20 films and spent over $100 in cumulative transaction payments.
* **Case Study 2: Film Performance Review**: Filters out underperforming assets (fewer than 5 overall rentals) to flag them for potential shelf-space clearance and inventory consolidation.
