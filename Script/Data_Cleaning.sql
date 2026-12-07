CREATE DATABASE IF NOT EXISTS `E-Commerce`;
USE `E-Commerce`;

-- Data Cleaning
DESC customers;
DESC products;
DESC orders;
DESC orderdetails;

SELECT * FROM customers;
SELECT * FROM orderdetails;
SELECT * FROM orders;
SELECT * FROM product;

-- Renaming Columns For Better understanding
ALTER TABLE customers
RENAME COLUMN name TO Name;
ALTER TABLE customers
RENAME COLUMN location TO Location;

-- orderdeails Table
ALTER TABLE orderdetails
RENAME COLUMN quantity To Quantity_Purchase;
ALTER TABLE orderdetails
RENAME COLUMN price_per_unit To Price_Per_Unit;

-- orders Table
ALTER TABLE orders
RENAME COLUMN order_date TO Order_Date;
ALTER TABLE  orders
RENAME COLUMN total_amount TO Total_Amount;

-- product Table
ALTER TABLE product
RENAME COLUMN name TO Name;
ALTER TABLE product
RENAME COLUMN category TO Category;
ALTER TABLE product
RENAME COLUMN price TO Price;

-- Converting text to Date Data Type for Order_date
ALTER TABLE orders
MODIFY COLUMN Order_Date DATE;

-- Handling inconsistent product name
SELECT * FROM product;

SET SQL_SAFE_UPDATES =0;

UPDATE product
SET Name = 'Smartphone 6'
WHERE product_id=1;

UPDATE product
SET Name = 'Laptop 15 Pro'
WHERE product_id=2;