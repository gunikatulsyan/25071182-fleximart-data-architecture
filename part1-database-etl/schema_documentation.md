1. Entity–Relationship Description (Text Format)

ENTITY: Customers

Purpose:
Stores information about customers registered on the FlexiMart platform.

Attributes:
Customer_id – Unique identifier for each customer (Primary Key)  
first_name – Customer’s first name  
last_name – Customer’s last name  
email – Unique email address of the customer  
phone – Customer’s contact number  
city – City where the customer resides  
registration_date – Date on which the customer registered

Relationships:
One customer can place many orders
Relationship type: One-to-Many

ENTITY: Products

Purpose:
Stores details of products available for sale on the FlexiMart platform.

Attributes:
product_id – Unique identifier for each product (Primary Key)  
product_name – Name of the product  
category – Category to which the product belongs  
price – Selling price of the product  
stock_quantity – Number of units available in stock

Relationships:
One product can appear in many order items  
Relationship type: One-to-Many

ENTITY: Orders

Purpose:  
Stores order-level transaction information for customer purchases.

Attributes:
order_id – Unique identifier for each order (Primary Key)  
customer_id – Identifier of the customer who placed the order (Foreign Key)  
order_date – Date on which the order was placed  
total_amount – Total monetary value of the order  
status – Current status of the order (e.g., Pending, Completed)

Relationships:
Each order is placed by one customer
Each order can contain many order items

ENTITY: Order_Items

Purpose:  
Stores line-item level details for products included in each order.

Attributes:  
order_item_id – Unique identifier for each order item (Primary Key)  
order_id – Identifier of the related order (Foreign Key)  
product_id – Identifier of the product sold (Foreign Key)  
quantity – Number of units ordered  
unit_price – Price per unit at the time of purchase  
subtotal – Total price for the item (quantity × unit_price)

Relationships:  
Each order item belongs to one order  
Each order item refers to one product

2. Normalization Explanation

TThe FlexiMart database schema is designed to conform to Third Normal Form (3NF) in order to ensure data consistency and eliminate redundancy. Each table uses a single-column primary key, ensuring that all non-key attributes are fully functionally dependent on the primary key, and therefore no partial dependencies exist.
3.  Sample Data Representation

Customers

| customer_id | first_name | last_name | email                  | city      | registration_date |
| ----------- | ---------- | --------- | ---------------------- | --------- | ----------------- |
| 1           | Rahul      | Sharma    | rahul.sharma@gmail.com | Bangalore | 2023-01-15        |
| 2           | Priya      | Patel     | priya.patel@yahoo.com  | Mumbai    | 2023-02-20        |

Products

| product_id | product_name | category    | price | stock_quantity |
| ---------- | ------------ | ----------- | ----- | -------------- |
| 1          | Laptop       | Electronics | 55000 | 20             |
| 2          | Headphones   | Electronics | 3000  | 50             |

Orders

| order_id | customer_id | order_date | total_amount | status    |
| -------- | ----------- | ---------- | ------------ | --------- |
| 101      | 1           | 2024-01-15 | 58000        | Completed |

Order_Items

| order_item_id | order_id | product_id | quantity | unit_price | subtotal |
| ------------- | -------- | ---------- | -------- | ---------- | -------- |
| 1             | 101      | 1          | 1        | 55000      | 55000    |
