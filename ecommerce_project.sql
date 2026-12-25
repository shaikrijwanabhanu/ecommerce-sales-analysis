create database store;
go
use store;
go

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(50)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name VARCHAR(50),
  category VARCHAR(30),
  price DECIMAL(10,2)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO customers VALUES
(1,'Ravi','Ongole'),
(2,'Priya','Guntur'),
(3,'Kiran','Vijayawada');

INSERT INTO products VALUES
(1,'Mouse','Electronics',500),
(2,'Keyboard','Electronics',900),
(3,'Notebook','Stationery',60);

INSERT INTO orders VALUES
(1,1,1,2,'2026-10-05'),
(2,2,3,10,'2026-10-12'),
(3,1,2,1,'2026-11-03'),
(4,3,1,1,'2026-11-20');


SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;


SELECT SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

SELECT c.name, SUM(o.quantity * p.price) AS spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY spent DESC;

SELECT MONTH(o.order_date) AS month, SUM(o.quantity * p.price) AS sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY MONTH(o.order_date)
ORDER BY month;

SELECT p.category, SUM(o.quantity * p.price) AS sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY sales DESC;