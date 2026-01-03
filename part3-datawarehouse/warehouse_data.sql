USE fleximart_dw;

INSERT INTO dim_date
(date_key, full_date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend)
VALUES
(20240101,'2024-01-01','Monday',1,1,'January','Q1',2024,false),
(20240102,'2024-01-02','Tuesday',2,1,'January','Q1',2024,false),
(20240103,'2024-01-03','Wednesday',3,1,'January','Q1',2024,false),
(20240104,'2024-01-04','Thursday',4,1,'January','Q1',2024,false),
(20240105,'2024-01-05','Friday',5,1,'January','Q1',2024,false),
(20240106,'2024-01-06','Saturday',6,1,'January','Q1',2024,true),
(20240107,'2024-01-07','Sunday',7,1,'January','Q1',2024,true),
(20240108,'2024-01-08','Monday',8,1,'January','Q1',2024,false),
(20240109,'2024-01-09','Tuesday',9,1,'January','Q1',2024,false),
(20240110,'2024-01-10','Wednesday',10,1,'January','Q1',2024,false),
(20240111,'2024-01-11','Thursday',11,1,'January','Q1',2024,false),
(20240112,'2024-01-12','Friday',12,1,'January','Q1',2024,false),
(20240113,'2024-01-13','Saturday',13,1,'January','Q1',2024,true),
(20240114,'2024-01-14','Sunday',14,1,'January','Q1',2024,true),
(20240115,'2024-01-15','Monday',15,1,'January','Q1',2024,false),
(20240120,'2024-01-20','Saturday',20,1,'January','Q1',2024,true),
(20240121,'2024-01-21','Sunday',21,1,'January','Q1',2024,true),
(20240127,'2024-01-27','Saturday',27,1,'January','Q1',2024,true),
(20240128,'2024-01-28','Sunday',28,1,'January','Q1',2024,true),
(20240201,'2024-02-01','Thursday',1,2,'February','Q1',2024,false),
(20240202,'2024-02-02','Friday',2,2,'February','Q1',2024,false),
(20240203,'2024-02-03','Saturday',3,2,'February','Q1',2024,true),
(20240204,'2024-02-04','Sunday',4,2,'February','Q1',2024,true),
(20240205,'2024-02-05','Monday',5,2,'February','Q1',2024,false),
(20240206,'2024-02-06','Tuesday',6,2,'February','Q1',2024,false),
(20240207,'2024-02-07','Wednesday',7,2,'February','Q1',2024,false),
(20240208,'2024-02-08','Thursday',8,2,'February','Q1',2024,false),
(20240209,'2024-02-09','Friday',9,2,'February','Q1',2024,false),
(20240210,'2024-02-10','Saturday',10,2,'February','Q1',2024,true),
(20240211,'2024-02-11','Sunday',11,2,'February','Q1',2024,true),
(20240212,'2024-02-12','Monday',12,2,'February','Q1',2024,false),
(20240213,'2024-02-13','Tuesday',13,2,'February','Q1',2024,false),
(20240214,'2024-02-14','Wednesday',14,2,'February','Q1',2024,false),
(20240215,'2024-02-15','Thursday',15,2,'February','Q1',2024,false),
(20240217,'2024-02-17','Saturday',17,2,'February','Q1',2024,true),
(20240218,'2024-02-18','Sunday',18,2,'February','Q1',2024,true),
(20240224,'2024-02-24','Saturday',24,2,'February','Q1',2024,true);


INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001','Laptop','Electronics','Computers',55000),
('P002','Smartphone','Electronics','Mobile',45000),
('P003','Headphones','Electronics','Audio',3000),
('P004','T-Shirt','Clothing','Topwear',1200),
('P005','Jeans','Clothing','Bottomwear',2500),
('P006','Jacket','Clothing','Outerwear',5000),
('P007','Office Chair','Furniture','Seating',8000),
('P008','Dining Table','Furniture','Table',30000),
('P009','Sofa','Furniture','Living',60000),
('P010','Mouse','Electronics','Accessories',800),
('P011','Keyboard','Electronics','Accessories',1500),
('P012','Shoes','Clothing','Footwear',3500),
('P013','Bookshelf','Furniture','Storage',12000),
('P014','Monitor','Electronics','Display',18000),
('P015','Bed','Furniture','Bedroom',45000);

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001','Rahul Sharma','Mumbai','Maharashtra','Consumer'),
('C002','Priya Patel','Ahmedabad','Gujarat','Consumer'),
('C003','Amit Verma','Delhi','Delhi','Corporate'),
('C004','Sneha Reddy','Hyderabad','Telangana','Consumer'),
('C005','Arjun Singh','Mumbai','Maharashtra','Corporate'),
('C006','Kavya Iyer','Chennai','Tamil Nadu','Consumer'),
('C007','Rohit Gupta','Delhi','Delhi','Home Office'),
('C008','Neha Jain','Jaipur','Rajasthan','Consumer'),
('C009','Suresh Kumar','Bangalore','Karnataka','Corporate'),
('C010','Pooja Nair','Kochi','Kerala','Consumer'),
('C011','Manish Shah','Ahmedabad','Gujarat','Home Office'),
('C012','Anjali Mehta','Mumbai','Maharashtra','Consumer');



INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240106,1,1,2,55000,5000,105000),
(20240107,2,2,1,45000,0,45000),
(20240113,3,3,3,3000,0,9000),
(20240114,4,4,5,1200,0,6000),
(20240120,5,5,2,2500,0,5000),
(20240121,6,6,1,5000,500,4500),
(20240127,7,7,1,8000,0,8000),
(20240128,8,8,1,30000,2000,28000),
(20240203,9,9,1,60000,5000,55000),
(20240204,10,10,4,800,0,3200),
(20240210,11,11,3,1500,0,4500),
(20240211,12,12,2,3500,500,6500),
(20240217,13,1,1,12000,0,12000),
(20240218,14,2,2,18000,2000,34000),
(20240224,15,3,1,45000,5000,40000);


