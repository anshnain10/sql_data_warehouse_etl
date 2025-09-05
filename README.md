# Data Warehouse and Analytics Project 🚀

Welcome to the **Data Warehouse and Analytics Project** repository!  
This project demonstrates a complete **data warehousing and analytics solution** — from building a modern data warehouse to generating actionable business insights.  
It is designed as a **portfolio project** to showcase industry best practices in **Data Engineering, ETL, and Analytics**.

---

## 🏗️ Data Architecture

The project follows the **Medallion Architecture** with **Bronze, Silver, and Gold layers**:

- **Bronze Layer**: Stores raw data ingested directly from source systems (ERP & CRM CSV files) into SQL Server.  
- **Silver Layer**: Cleansed, standardized, and normalized data prepared for downstream analytics.  
- **Gold Layer**: Business-ready data modeled into a **Star Schema**, optimized for reporting and insights.  

---

## 📖 Project Overview

### Key Components
1. **Data Architecture**: Designing a modern data warehouse with Medallion Architecture.  
2. **ETL Pipelines**: Extract, Transform, and Load (ETL) processes from CSV source systems into SQL Server (running inside Docker).  
3. **Data Modeling**: Fact & Dimension tables optimized for analytical queries.  
4. **Analytics & Reporting**: SQL-based reporting and dashboards delivering actionable insights.  

---

## 🎯 Skills Demonstrated

This project highlights hands-on expertise in:

- **SQL Development**  
- **Dockerized SQL Server Deployment**  
- **Azure Data Studio for DB Management**  
- **Data Architecture & Engineering**  
- **ETL Pipeline Development**  
- **Data Modeling (Star Schema)**  
- **Data Analytics & Business Intelligence**  

Perfect for showcasing a strong foundation in **Data Engineering & Analytics**.

---

## 🛠️ Tools & Technologies

- **Docker** – Containerized SQL Server instance  
- **SQL Server Express (in Docker)** – Lightweight database server  
- **Azure Data Studio** – Cross-platform GUI for SQL Server  
- **Git & GitHub** – Version control & collaboration  
- **DrawIO** – Architecture & data modeling diagrams  
- **Notion** – Project planning and documentation  
- **CSV Datasets (ERP & CRM)** – Provided as project source data  

---

## 🚀 Project Requirements

### Data Engineering (Warehouse Development)
- Import data from **ERP and CRM CSV files**.  
- Cleanse & resolve **data quality issues**.  
- Integrate data into a single **user-friendly model**.  
- Provide clear **documentation & metadata**.  

### Data Analytics (BI & Insights)
Develop SQL-based reports & dashboards for insights into:
- **Customer Behavior**  
- **Product Performance**  
- **Sales Trends**  

---

## 📂 Repository Structure

```
data-warehouse-project/
│
├── datasets/                 # Raw ERP & CRM datasets
│
├── docs/                     # Documentation & architecture
│   ├── etl.drawio            # ETL techniques & flows
│   ├── data_architecture.drawio
│   ├── data_catalog.md       # Dataset metadata
│   ├── data_flow.drawio
│   ├── data_models.drawio    # Star schema models
│   ├── naming-conventions.md
│
├── scripts/                  # SQL scripts
│   ├── bronze/               # Raw data ingestion
│   ├── silver/               # Data cleaning & transformations
│   ├── gold/                 # Star schema & analytics models
│
├── tests/                    # Data quality & validation scripts
│
├── README.md                 # Project overview & instructions

---

## 📊 Example Business Insights

1. **Top-performing products** by revenue & sales volume  
2. **Customer segmentation** by purchasing behavior  
3. **Monthly sales growth trends**  
4. **Customer churn indicators**  
5. **Cross-sell opportunities** between ERP & CRM datasets  

---

### 📌 License
This project is licensed under the MIT License.  
Feel free to use and adapt it for learning and portfolio purposes.
