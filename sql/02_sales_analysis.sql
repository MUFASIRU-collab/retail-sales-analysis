
USE retail_sales;

-- 1. Calculate total revenue
SELECT
    SUM(Sales_Amount) AS Total_Revenue
FROM sales;

-- 2. Count total orders
SELECT
    COUNT(Order_ID) AS Total_Orders
FROM sales;

-- 3. Find the best-selling products
SELECT
    Product,
    SUM(Quantity) AS Units_Sold
FROM sales
GROUP BY Product
ORDER BY Units_Sold DESC;

-- 4. Calculate revenue by region
SELECT
    Region,
    SUM(Sales_Amount) AS Regional_Revenue
FROM sales
GROUP BY Region
ORDER BY Regional_Revenue DESC;

-- 5. Analyse monthly sales
SELECT
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales_Amount) AS Monthly_Revenue
FROM sales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;
