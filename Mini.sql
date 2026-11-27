CREATE DATABASE shopping_management;

USE shopping_management;

CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
price DECIMAL(10,2) CHECK(price>0),
stock_quantity INT DEFAULT 0 CHECK(stock_quantity>=0),
supplier VARCHAR(100),
created_date DATE
);

CREATE TABLE customers(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
city VARCHAR(50),
age INT CHECK(age>=18),
registration_date DATE
);

CREATE TABLE sales(
sale_id INT PRIMARY KEY,
customer_id INT,
product_id INT,
quantity INT CHECK(quantity>0),
total_amount DECIMAL(10,2) CHECK(total_amount>=0),
payment_mode VARCHAR(30) DEFAULT 'Cash',
sale_date DATE,
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(product_id) REFERENCES products(product_id)
);

SHOW DATABASES;

USE shopping_management;

SHOW TABLES;

DESC products;

DESC customers;

DESC sales;
INSERT INTO products VALUES
(101,'Samsung Phone','Electronics',25000,20,'Tech World','2026-01-01'),
(102,'iPhone','Electronics',65000,8,'Apple Tech','2026-01-02'),
(103,'Laptop','Electronics',55000,12,'Tech Solutions','2026-01-03'),
(104,'Headphones','Electronics',1500,30,'Sound Tech','2026-01-04'),
(105,'Keyboard','Electronics',1200,25,'Tech World','2026-01-05'),
(106,'Office Chair','Furniture',6000,15,'Comfort Furniture','2026-01-06'),
(107,'Wooden Table','Furniture',12000,7,'Home Furniture','2026-01-07'),
(108,'Sofa','Furniture',30000,5,'Comfort Furniture','2026-01-08'),
(109,'Bookshelf','Furniture',5000,10,'Home Furniture','2026-01-09'),
(110,'T-Shirt','Clothing',800,40,'Fashion Hub','2026-01-10'),
(111,'Jeans','Clothing',1800,25,'Fashion Hub','2026-01-11'),
(112,'Shoes','Clothing',2500,18,'Style Tech','2026-01-12'),
(113,'Smart Watch','Accessories',3500,14,'Tech World','2026-01-13'),
(114,'Backpack','Accessories',1500,22,'Bag World','2026-01-14'),
(115,'Water Bottle','Accessories',500,50,'Home Products','2026-01-15');

INSERT INTO customers VALUES
(201,'Arun','arun@gmail.com','Bangalore',22,'2026-01-01'),
(202,'Rahul','rahul@gmail.com','Chennai',25,'2026-01-02'),
(203,'Priya','priya@gmail.com','Mysore',24,'2026-01-03'),
(204,'Sneha','sneha@gmail.com','Hyderabad',23,'2026-01-04'),
(205,'Kiran','kiran@gmail.com','Bangalore',27,'2026-01-05'),
(206,'Anjali','anjali@gmail.com','Chennai',26,'2026-01-06'),
(207,'Varun','varun@gmail.com','Mysore',29,'2026-01-07'),
(208,'Divya','divya@gmail.com','Hyderabad',21,'2026-01-08'),
(209,'Ravi','ravi@gmail.com','Mumbai',28,'2026-01-09'),
(210,'Meena','meena@gmail.com','Bangalore',24,'2026-01-10'),
(211,'Ajay','ajay@gmail.com','Chennai',30,'2026-01-11'),
(212,'Kavya','kavya@gmail.com','Mysore',22,'2026-01-12'),
(213,'Suresh','suresh@gmail.com','Mumbai',26,'2026-01-13'),
(214,'Pooja','pooja@gmail.com','Hyderabad',25,'2026-01-14'),
(215,'Manoj','manoj@gmail.com','Bangalore',29,'2026-01-15');



SELECT * FROM products WHERE product_name LIKE 'S%';
SELECT * FROM products WHERE product_name LIKE '%e';
SELECT * FROM products WHERE product_name LIKE '%Phone%';
SELECT * FROM customers WHERE customer_name LIKE 'A%';
SELECT * FROM customers WHERE city IN('Bangalore','Chennai','Mysore');
SELECT * FROM products WHERE price BETWEEN 1000 AND 10000;
SELECT * FROM customers WHERE age BETWEEN 20 AND 30;
SELECT * FROM products WHERE supplier LIKE '%Tech%';

SELECT * FROM products ORDER BY price ASC;
SELECT * FROM products ORDER BY price DESC;
SELECT * FROM products ORDER BY price DESC LIMIT 5;
SELECT * FROM products ORDER BY price ASC LIMIT 5;
SELECT * FROM customers ORDER BY customer_name ASC;
SELECT * FROM sales ORDER BY sale_date DESC LIMIT 10;
SELECT * FROM products ORDER BY stock_quantity ASC;

UPDATE products SET price=28000 WHERE product_id=101;
UPDATE products SET price=price+(price*10/100) WHERE category='Electronics';
UPDATE products SET stock_quantity=25 WHERE product_id=101;
UPDATE customers SET city='Chennai' WHERE customer_id=201;
UPDATE customers SET email='arun_new@gmail.com' WHERE customer_id=201;
UPDATE sales SET payment_mode='UPI' WHERE sale_id=301;

DELETE FROM sales WHERE product_id=115;
DELETE FROM products WHERE product_id=115;
DELETE FROM sales WHERE customer_id=215;
DELETE FROM customers WHERE customer_id=215;
DELETE FROM sales WHERE sale_date<'2026-02-01';

ALTER TABLE products ADD COLUMN discount_percentage DECIMAL(5,2) DEFAULT 0;
ALTER TABLE customers ADD COLUMN mobile_number VARCHAR(15);
ALTER TABLE products MODIFY COLUMN supplier VARCHAR(150);
ALTER TABLE products RENAME COLUMN created_date TO product_added_date;
ALTER TABLE products ADD COLUMN product_status VARCHAR(30) DEFAULT 'Available';
ALTER TABLE products ADD COLUMN remarks VARCHAR(100);
ALTER TABLE products DROP COLUMN remarks;

DESC products;
DESC customers;

SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_sales FROM sales;
SELECT SUM(total_amount) AS total_revenue FROM sales;
SELECT AVG(price) AS average_product_price FROM products;
SELECT MAX(price) AS highest_price FROM products;
SELECT MIN(price) AS lowest_price FROM products;
SELECT MAX(total_amount) AS highest_sales_amount FROM sales;
SELECT SUM(quantity) AS total_quantity_sold FROM sales;
SELECT AVG(total_amount) AS average_sales_value FROM sales;

SELECT category,COUNT(*) AS total_products FROM products GROUP BY category;
SELECT category,AVG(price) AS average_price FROM products GROUP BY category;
SELECT category,SUM(stock_quantity) AS total_stock FROM products GROUP BY category;

SELECT products.category,SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.category;

SELECT payment_mode,COUNT(*) AS total_transactions FROM sales GROUP BY payment_mode;

SELECT products.product_name,SUM(sales.quantity) AS total_sold
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.product_id,products.product_name;

SELECT category,COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*)>3;

SELECT products.product_name,SUM(sales.quantity) AS total_quantity
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.product_id,products.product_name
HAVING SUM(sales.quantity)>5;

SELECT payment_mode,COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode
HAVING COUNT(*)>5;

SELECT customers.customer_name,sales.*
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id;

SELECT products.product_name,sales.quantity
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id;

SELECT customers.customer_name,products.product_name,sales.total_amount
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id
INNER JOIN products
ON sales.product_id=products.product_id;

SELECT customers.customer_name,products.product_name
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id
INNER JOIN products
ON sales.product_id=products.product_id;

SELECT customers.customer_name,sales.sale_id
FROM customers
LEFT JOIN sales
ON customers.customer_id=sales.customer_id;

SELECT products.product_name,sales.sale_id
FROM products
LEFT JOIN sales
ON products.product_id=sales.product_id;

SELECT sales.*,customers.customer_name
FROM sales
RIGHT JOIN customers
ON sales.customer_id=customers.customer_id;

SELECT customers.customer_name,products.product_name,products.category,sales.quantity,sales.payment_mode,sales.total_amount
FROM sales
INNER JOIN customers
ON sales.customer_id=customers.customer_id
INNER JOIN products
ON sales.product_id=products.product_id;

SELECT * FROM products;
SELECT * FROM products WHERE stock_quantity<10;

SELECT category,COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT MAX(price) AS highest_price,MIN(price) AS lowest_price FROM products;

SELECT * FROM customers;

SELECT sales.*,customers.customer_name,products.product_name
FROM sales
INNER JOIN customers
ON sales.customer_id=customers.customer_id
INNER JOIN products
ON sales.product_id=products.product_id;

SELECT SUM(total_amount) AS total_revenue FROM sales;

SELECT payment_mode,SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT products.product_name,SUM(sales.quantity) AS total_quantity
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.product_id,products.product_name
ORDER BY total_quantity DESC;

SELECT customers.customer_name,SUM(sales.total_amount) AS total_purchase
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id
GROUP BY customers.customer_id,customers.customer_name;

SELECT products.product_name,SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.product_id,products.product_name
ORDER BY total_revenue DESC
LIMIT 1;

SELECT customers.customer_name,sales.total_amount
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id
ORDER BY sales.total_amount DESC
LIMIT 1;

SELECT products.*
FROM products
LEFT JOIN sales
ON products.product_id=sales.product_id
WHERE sales.product_id IS NULL;

SELECT customers.*
FROM customers
LEFT JOIN sales
ON customers.customer_id=sales.customer_id
WHERE sales.customer_id IS NULL;

SELECT products.category,SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.category
ORDER BY total_revenue DESC
LIMIT 1;

SELECT * FROM products WHERE stock_quantity<5;

SELECT payment_mode,SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT products.product_name,SUM(sales.quantity) AS total_quantity
FROM products
INNER JOIN sales
ON products.product_id=sales.product_id
GROUP BY products.product_id,products.product_name
ORDER BY total_quantity DESC
LIMIT 5;

SELECT customers.customer_name,COUNT(DISTINCT sales.product_id) AS different_products
FROM customers
INNER JOIN sales
ON customers.customer_id=sales.customer_id
GROUP BY customers.customer_id,customers.customer_name
HAVING COUNT(DISTINCT sales.product_id)>1;

SELECT DATE_FORMAT(sale_date,'%Y-%m') AS sales_month,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_quantity,
SUM(total_amount) AS total_revenue,
AVG(total_amount) AS average_sales
FROM sales
GROUP BY DATE_FORMAT(sale_date,'%Y-%m')
ORDER BY sales_month;