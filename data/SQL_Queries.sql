
-- ============================================================
-- Sales Performance Dashboard SQL Queries
-- Database: retail_sales.db
-- Table: retail_sales_data
-- ============================================================

-- 1. View all records
SELECT * FROM retail_sales_data;

-- 2. Total number of orders
SELECT COUNT(*) AS Total_Orders
FROM retail_sales_data;

-- 3. Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales_data;

-- 4. Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_data;

-- 5. Total Cost
SELECT ROUND(SUM(Cost),2) AS Total_Cost
FROM retail_sales_data;

-- 6. Profit Margin (%)
SELECT ROUND((SUM(Profit)/SUM(Sales))*100,2) AS Profit_Margin
FROM retail_sales_data;

-- 7. Average Order Value
SELECT ROUND(AVG(Sales),2) AS Avg_Order_Value
FROM retail_sales_data;

-- 8. Total Quantity Sold
SELECT SUM(Quantity) AS Total_Quantity
FROM retail_sales_data;

-- 9. Sales by Category
SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 10. Profit by Category
SELECT Category,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 11. Orders by Category
SELECT Category,
       COUNT(*) AS Orders
FROM retail_sales_data
GROUP BY Category
ORDER BY Orders DESC;

-- 12. Sales by Region
SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 13. Profit by Region
SELECT Region,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_data
GROUP BY Region
ORDER BY Total_Profit DESC;

-- 14. Quantity Sold by Region
SELECT Region,
       SUM(Quantity) AS Quantity_Sold
FROM retail_sales_data
GROUP BY Region;

-- 15. Monthly Sales Trend
SELECT strftime('%m', "Order Date") AS Month,
       ROUND(SUM(Sales),2) AS Monthly_Sales
FROM retail_sales_data
GROUP BY Month
ORDER BY Month;

-- 16. Monthly Profit Trend
SELECT strftime('%m', "Order Date") AS Month,
       ROUND(SUM(Profit),2) AS Monthly_Profit
FROM retail_sales_data
GROUP BY Month
ORDER BY Month;

-- 17. Top 10 Products by Sales
SELECT Product,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 10;

-- 18. Top 10 Products by Profit
SELECT Product,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_data
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 10;

-- 19. Top 10 Highest Sales Orders
SELECT "Order ID", Product, Sales
FROM retail_sales_data
ORDER BY Sales DESC
LIMIT 10;

-- 20. Top 10 Highest Profit Orders
SELECT "Order ID", Product, Profit
FROM retail_sales_data
ORDER BY Profit DESC
LIMIT 10;

-- 21. Lowest Profit Orders
SELECT "Order ID", Product, Profit
FROM retail_sales_data
ORDER BY Profit ASC
LIMIT 10;

-- 22. Product-wise Sales and Profit
SELECT Product,
       ROUND(SUM(Sales),2) AS Sales,
       ROUND(SUM(Profit),2) AS Profit
FROM retail_sales_data
GROUP BY Product
ORDER BY Profit DESC;

-- 23. Region-wise Profit Margin
SELECT Region,
ROUND((SUM(Profit)/SUM(Sales))*100,2) AS Profit_Margin
FROM retail_sales_data
GROUP BY Region
ORDER BY Profit_Margin DESC;

-- 24. Category-wise Average Sales
SELECT Category,
ROUND(AVG(Sales),2) AS Avg_Sales
FROM retail_sales_data
GROUP BY Category;

-- 25. Highest Selling Category
SELECT Category,
ROUND(SUM(Sales),2) AS Sales
FROM retail_sales_data
GROUP BY Category
ORDER BY Sales DESC
LIMIT 1;

-- 26. Highest Selling Region
SELECT Region,
ROUND(SUM(Sales),2) AS Sales
FROM retail_sales_data
GROUP BY Region
ORDER BY Sales DESC
LIMIT 1;

-- 27. Most Profitable Product
SELECT Product,
ROUND(SUM(Profit),2) AS Profit
FROM retail_sales_data
GROUP BY Product
ORDER BY Profit DESC
LIMIT 1;

-- 28. Total Sales, Profit & Orders (Dashboard KPIs)
SELECT
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit,
COUNT(*) AS Total_Orders,
ROUND((SUM(Profit)/SUM(Sales))*100,2) AS Profit_Margin
FROM retail_sales_data;

-- 29. Verify Dashboard Category Filter
SELECT Category,
COUNT(*) AS Orders,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit
FROM retail_sales_data
GROUP BY Category;

-- 30. Verify Dashboard Region Filter
SELECT Region,
COUNT(*) AS Orders,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit
FROM retail_sales_data
GROUP BY Region;
