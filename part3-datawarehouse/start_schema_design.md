Section 1: Schema Overview

The FlexiMart data warehouse uses a star schema** design to support efficient analytical queries on historical sales data. The schema consists of one central fact table surrounded by multiple dimension tables.



DIMENSION TABLE: dim_date

Purpose:  
Provides time-based attributes for analyzing sales trends over different periods.



Attributes:
date_key (PK) – Surrogate key in YYYYMMDD format  
full_date – Actual calendar date  
day_of_week – Monday, Tuesday, etc.  
month – Numeric month (1–12)  
month_name – Month name (January, February, etc.)  
quarter – Q1, Q2, Q3, Q4  
year – Year (e.g., 2023, 2024)  
is_weekend – Boolean flag  


DIMENSION TABLE: dim_product

Purpose:  
Stores descriptive information about products sold.

Attributes:
product_key (PK) – Surrogate key  
product_id – Source system product identifier  
product_name – Name of the product  
category – Product category  
brand – Product brand  


DIMENSION TABLE: dim_customer

Purpose:  
Stores customer-related attributes for customer-level analysis.

Attributes:
customer_key(PK) – Surrogate key  
customer_id – Source system customer identifier  
customer_name – Full name of the customer  
city – City of residence  
registration_date – Date the customer registered  

The chosen granularity of one row per product per order line item provides the most detailed level of sales data, enabling accurate analysis of product performance, customer behavior, and revenue patterns. This granularity supports flexible aggregation without losing important transaction-level details.

Surrogate keys are used instead of natural keys to ensure consistency and stability within the data warehouse. Natural keys from source systems may change or vary across systems, whereas surrogate keys are system-generated, compact, and optimized for join performance.

This star schema design supports drill-down operations (for example, from yearly sales to monthly or daily sales) and roll-up operations (such as aggregating product-level sales to category-level summaries). The separation of facts and dimensions enables fast query execution and simplifies analytical reporting.
