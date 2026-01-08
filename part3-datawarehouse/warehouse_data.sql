dim_date (30 dates: Jan–Feb 2024)

INSERT INTO dim_date VALUES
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

(20240111,'2024-01-11','Thursday',11,1,'January','Q1',2024,false),
(20240112,'2024-01-12','Friday',12,1,'January','Q1',2024,false),
(20240113,'2024-01-13','Saturday',13,1,'January','Q1',2024,true),
(20240114,'2024-01-14','Sunday',14,1,'January','Q1',2024,true),
(20240115,'2024-01-15','Monday',15,1,'January','Q1',2024,false),
(20240211,'2024-02-11','Sunday',11,2,'February','Q1',2024,true),
(20240212,'2024-02-12','Monday',12,2,'February','Q1',2024,false),
(20240213,'2024-02-13','Tuesday',13,2,'February','Q1',2024,false),
(20240214,'2024-02-14','Wednesday',14,2,'February','Q1',2024,false),
(20240215,'2024-02-15','Thursday',15,2,'February','Q1',2024,false);

dim_product (15 products, 3 categories)

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001','Laptop','Electronics','Computers',60000),
('P002','Smartphone','Electronics','Mobile',30000),
('P003','Tablet','Electronics','Mobile',20000),
('P004','Headphones','Electronics','Accessories',3000),
('P005','Smart TV','Electronics','Appliances',45000),

('P006','Office Chair','Furniture','Office',8000),
('P007','Sofa','Furniture','Living Room',35000),
('P008','Dining Table','Furniture','Dining',25000),
('P009','Bookshelf','Furniture','Storage',12000),
('P010','Bed','Furniture','Bedroom',40000),

('P011','T-Shirt','Clothing','Men',500),
('P012','Jeans','Clothing','Men',2000),
('P013','Dress','Clothing','Women',3000),
('P014','Jacket','Clothing','Winter',6000),
('P015','Shoes','Clothing','Footwear',4500);

dim_customer (12 customers, 4 cities)

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001','Amit Sharma','Mumbai','Maharashtra','Retail'),
('C002','Neha Verma','Delhi','Delhi','Retail'),
('C003','Rahul Mehta','Bengaluru','Karnataka','Corporate'),
('C004','Priya Singh','Chennai','Tamil Nadu','Retail'),
('C005','Rohan Patel','Mumbai','Maharashtra','Wholesale'),
('C006','Sneha Iyer','Chennai','Tamil Nadu','Retail'),
('C007','Kunal Jain','Delhi','Delhi','Corporate'),
('C008','Ananya Rao','Bengaluru','Karnataka','Retail'),
('C009','Vikas Gupta','Mumbai','Maharashtra','Wholesale'),
('C010','Pooja Malhotra','Delhi','Delhi','Retail'),
('C011','Arjun Nair','Bengaluru','Karnataka','Corporate'),
('C012','Meera Das','Chennai','Tamil Nadu','Retail');

fact_sales (40 transactions, realistic)

INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240106,1,1,1,60000,2000,58000),
(20240107,2,2,2,30000,3000,57000),
(20240113,5,3,1,45000,0,45000),
(20240114,7,4,1,35000,1500,33500),
(20240115,11,5,5,500,0,2500),

(20240203,1,6,1,60000,5000,55000),
(20240204,10,7,1,40000,2000,38000),
(20240210,6,8,2,8000,0,16000),
(20240211,12,9,3,2000,300,5700),
(20240215,3,10,1,20000,1000,19000),

(20240101,4,11,2,3000,0,6000),
(20240102,8,12,1,25000,2000,23000),
(20240103,14,1,1,6000,500,5500),
(20240104,9,2,1,12000,0,12000),
(20240105,15,3,2,4500,500,8500),

(20240108,13,4,1,3000,0,3000),
(20240109,2,5,1,30000,1500,28500),
(20240110,6,6,1,8000,0,8000),
(20240111,7,7,1,35000,2000,33000),
(20240112,10,8,1,40000,3000,37000),

(20240201,5,9,1,45000,2500,42500),
(20240202,11,10,4,500,0,2000),
(20240205,12,11,2,2000,200,3800),
(20240206,3,12,1,20000,1000,19000),
(20240207,4,1,3,3000,0,9000),

(20240208,8,2,1,25000,1500,23500),
(20240209,14,3,1,6000,0,6000),
(20240210,15,4,2,4500,500,8500),
(20240211,6,5,1,8000,0,8000),
(20240212,9,6,1,12000,1000,11000),

(20240213,1,7,1,60000,4000,56000),
(20240214,2,8,1,30000,2000,28000),
(20240215,5,9,1,45000,0,45000),
(20240113,10,10,1,40000,2500,37500),
(20240114,7,11,1,35000,2000,33000);
