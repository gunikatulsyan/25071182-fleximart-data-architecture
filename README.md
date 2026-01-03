Student Name: Gunika Tulsyan   
Email:tulsyanunika@gmail.com  
Date: 3rd January 2026


Project Overview

This project implements a complete data architecture solution for FlexiMart, covering data ingestion, transformation, storage, and analytics. Raw transactional data is processed through an ETL pipeline, stored in relational and NoSQL databases, and finally modeled in a data warehouse to support analytical queries and business insights.



Repository Structure


├── part1-database-etl/
│   ├── etl_pipeline.py
│   ├── schema_documentation.md
│   ├── business_queries.sql
│   └── data_quality_report.txt
├── part2-nosql/
│   ├── nosql_analysis.md
│   ├── mongodb_operations.js
│   └── products_catalog.json
├── part3-datawarehouse/
│   ├── star_schema_design.md
│   ├── warehouse_schema.sql
│   ├── warehouse_data.sql
│   └── analytics_queries.sql
└── README.md

Technologies Used

Python 3.x, pandas, mysql-connector-python
MySQL 8.0 / PostgreSQL 14
MongoDB 6.0


Database Setup

Create databases
mysql -u root -p -e "CREATE DATABASE fleximart;"
mysql -u root -p -e "CREATE DATABASE fleximart_dw;"

Run Part 1 - ETL Pipeline
python part1-database-etl/etl_pipeline.py

Run Part 1 - Business Queries
mysql -u root -p fleximart < part1-database-etl/business_queries.sql

Run Part 3 - Data Warehouse
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_schema.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql


MongoDB Setup

mongosh < part2-nosql/mongodb_operations.js

Key Learnings

Through this project, I gained hands-on experience in designing ETL pipelines, validating and cleaning raw data, and implementing relational database schemas. I learned how NoSQL databases support flexible data models and how star schemas enable efficient analytical querying. The project strengthened my understanding of end-to-end data architecture and real-world data processing workflows.

Challenges Faced

Handling inconsistent and missing data:
Raw CSV files contained missing and invalid values. This was addressed by implementing data validation and cleaning logic during the ETL process.

Designing an efficient warehouse schema:
Identifying appropriate fact and dimension tables required careful analysis of business requirements. This was resolved by applying star schema principles and separating transactional and analytical workloads.