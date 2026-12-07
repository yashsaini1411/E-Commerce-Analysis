-- Product Analysis

-- Purchase high value product (product with Avg quantity purchase is 2 and high revenue)
SELECT product_id,
AVG(Quantity_Purchase) AS AvgQuantity,
SUM(Quantity_Purchase*Price_Per_Unit) AS TotalRevenue
FROM orderdetails
GROUP BY product_id
HAVING AvgQuantity=2
ORDER BY TotalRevenue DESC;

-- Category-wise Customer Reach( Category Wise Unique customer count)

SELECT p.Category,
COUNT(DISTINCT o.customer_id) AS Total_Customer
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
INNER JOIN orders o
ON o.order_id = od.order_id
GROUP BY category
ORDER BY Total_Customer DESC;

-- Low Engagement Products(Product Purchased by less than 40% of customer base)

SELECT p.product_id, p.Name, COUNT(DISTINCT o.customer_id) AS UniqueCustomerCount 
FROM Product p 
JOIN OrderDetails od 
ON p.product_id = od.product_id
JOIN Orders o 
ON od.order_id = o.order_id 
GROUP BY p.product_id, p.Name
HAVING UniqueCustomerCount < (SELECT COUNT(*) FROM Customers) * 0.40;

-- Top 5 Best-Selling Products
SELECT p.product_id,
p.Name AS Product_Name,
SUM(od.Quantity_Purchase) AS Total_Quantity_Sold
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
GROUP BY p.product_id,p.Name
ORDER BY Total_Quantity_Sold DESC
LIMIT 5;

-- Product Revenue Contribution
SELECT p.product_id,
p.Name AS Product_Name,
SUM(od.Quantity_Purchase*od.Price_Per_Unit) AS Total_Revenue,
ROUND((SUM(od.Quantity_Purchase*od.Price_Per_Unit)/(SELECT SUM(Quantity_Purchase*Price_Per_Unit) FROM orderdetails))*100,2) AS Revenue_Contribution
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
GROUP BY p.product_id,p.Name
ORDER BY Total_Revenue DESC;

-- Category-wise Revenue and Quantity Analysis
SELECT p.Category,
SUM(od.Quantity_Purchase) AS Total_Quantity_Sold,
SUM(od.Quantity_Purchase*od.Price_Per_Unit) AS Total_Revenue
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
GROUP BY p.Category
ORDER BY Total_Revenue DESC;

-- Product Purchase Frequency

SELECT p.product_id,
p.Name AS Product_Name,
COUNT(DISTINCT od.order_id) AS Purchase_Frequency
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
GROUP BY p.product_id,p.Name
ORDER BY Purchase_Frequency DESC;

-- Product Demand by Month

SELECT DATE_FORMAT(o.Order_Date,'%Y-%m') AS Order_Month,
p.Name AS Product_Name,
SUM(od.Quantity_Purchase) AS Total_Quantity_Sold
FROM orders o
INNER JOIN orderdetails od
ON o.order_id = od.order_id
INNER JOIN product p
ON p.product_id = od.product_id
GROUP BY Order_Month,Product_Name
ORDER BY Order_Month;

-- Product Basket Analysis(Which two products are most frequently purchased together)

SELECT p.Name AS Product_1,
p1.Name AS Product_2,
COUNT(DISTINCT od.order_id) AS No_of_order
FROM orderdetails od
JOIN orderdetails od1
ON od.order_id = od1.order_id AND od.product_id < od1.product_id
JOIN product p
ON p.product_id = od.product_id
JOIN product p1
ON p1.product_id = od1.product_id
GROUP BY p.product_id,p.Name,p1.product_id,p1.Name
ORDER BY No_of_order DESC;