-- Sales Optimization
-- Sales trend Month-Over-Month Percentage

WITH cte AS(
    SELECT 
    DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
    SUM(Total_Amount) AS TotalSales
    FROM orders
    GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
),
cte2 AS(
    SELECT *,
    LAG(TotalSales) OVER(ORDER BY Month) AS prev_sal
    FROM cte
)
SELECT Month,TotalSales,prev_sal,
ROUND(((TotalSales-prev_sal)/prev_sal)*100,2) AS PercentChange
FROM cte2;

-- Monthly Order Volume(Month-Over-Month)
WITH Monthly_orders AS(
    SELECT 
    DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
    COUNT(*) AS Total_Order
    FROM orders
    GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
),
Prev_Month AS(
    SELECT *,
    LAG(Total_Order) OVER(ORDER BY Month) AS prev_month_order
    FROM Monthly_Orders
)
SELECT *,
ROUND(((Total_Order-prev_month_order)/prev_month_order)*100,2) AS PercentChange
FROM Prev_Month
ORDER BY Month;


-- Average order value fluctuation (How Avgerage change Month-over-Month)
WITH cte AS(
    SELECT
        DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
        ROUND(AVG(Total_Amount),2) AS AvgOrderValue
        FROM 
        orders
        GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
)
SELECT *,
LAG(AvgOrderValue)OVER(ORDER BY Month) AS Prev_avg,
ROUND((AvgOrderValue -
LAG(AvgOrderValue)OVER(ORDER BY Month)),2) AS ChangeInValue
FROM cte
ORDER BY ChangeInValue DESC;

-- Peak sale Period Identification (Month With Hignest Sales)

SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
SUM(Total_Amount) AS TotalSales
FROM orders
GROUP BY Month
ORDER BY TotalSales DESC;

-- Revenue Contribution by Month

SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
SUM(Total_Amount) AS TotalSales,
ROUND((SUM(Total_Amount)/(SELECT SUM(Total_Amount) FROM orders))*100,2) AS Revenue_contribution
FROM orders
GROUP BY Month;

-- Order Value Segmentation

WITH segment AS(
SELECT order_id,Total_Amount,
NTILE(4) OVER(ORDER BY Total_Amount) AS order_quartile
FROM orders
)
SELECT 
CASE
	WHEN order_quartile=1 THEN 'Low Value'
    WHEN order_quartile=2 THEN 'Med Value'
    WHEN order_quartile=3 THEN 'High value'
    ELSE 'Very High value'
END AS order_segment,
COUNT(*) AS No_of_order,
SUM(Total_Amount) AS Total_Revenue
FROM segment
GROUP BY order_segment;

-- Day-wise Sales Performance
SELECT DAYNAME(Order_Date) AS Day,
COUNT(*) AS Total_Order,
SUM(Total_Amount) AS Total_Revenue
FROM orders
GROUP BY Day
ORDER BY Total_Revenue DESC;

-- Cumulative Monthly Sales
WITH month_sale AS(
SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS Order_Month,
SUM(Total_Amount) AS Monthly_Sales
FROM orders
GROUP BY Order_Month
)
SELECT *,
SUM(Monthly_Sales) OVER(ORDER BY Order_Month) AS Cumulative_Sales
FROM month_sale;

