USE RetailSQLProject;
GO

-- 1. Q1 Total Business Performance (Sales, Profit, Total Orders)
SELECT 
    COUNT(OrderID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percent
FROM Orders;

-- 2. City-wise Sales & Profit (JOIN ka use: Customers + Orders ko jodna)
SELECT 
    c.City,
    COUNT(o.OrderID) AS Total_Orders,
    SUM(o.Sales) AS Total_Sales,
    SUM(o.Profit) AS Total_Profit
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.City
ORDER BY Total_Sales DESC;

-- 3. Top 3 Highest-Spending Customers (High-Value Customers dhoondhna)
SELECT TOP 3
    c.CustomerName,
    c.Segment,
    SUM(o.Sales) AS Total_Spent
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName, c.Segment
ORDER BY Total_Spent DESC;

-- 4. Category Performance (Kaunsi category sabse zyada kamayi de rahi hai)
SELECT 
    Category,
    COUNT(OrderID) AS Orders_Count,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 5. Monthly Sales Trend (Jan, Feb, Mar mein business kaisa chala)
SELECT 
    FORMAT(OrderDate, 'yyyy-MM') AS Order_Month,
    SUM(Sales) AS Monthly_Sales,
    SUM(Profit) AS Monthly_Profit
FROM Orders
GROUP BY FORMAT(OrderDate, 'yyyy-MM')
ORDER BY Order_Month;