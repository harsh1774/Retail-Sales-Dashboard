USE sales_project;

-- 1. Total Sales, Cost and Profit
SELECT
    SUM(SalesAmount) AS Total_Sales,
    SUM(CostAmount) AS Total_Cost,
    SUM(Profit) AS Total_Profit
FROM sales;


-- 2. Profit Margin
SELECT
    SUM(Profit) * 100.0 / NULLIF(SUM(SalesAmount), 0) AS Profit_Margin
FROM sales;


-- 3. Total Orders, Quantity and Active Customers
SELECT
    COUNT(DISTINCT ï»¿OrderID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT CustomerID) AS Active_Customers
FROM sales;


-- 4. Average Order Value
SELECT
    SUM(SalesAmount) * 1.0 /
    NULLIF(COUNT(DISTINCT ï»¿OrderID), 0) AS Average_Order_Value
FROM sales;


-- 5. Units Per Order
SELECT
    SUM(Quantity) * 1.0 /
    NULLIF(COUNT(DISTINCT ï»¿OrderID), 0) AS Units_Per_Order
FROM sales;


-- 6. Sales Per Customer
SELECT
    SUM(SalesAmount) * 1.0 /
    NULLIF(COUNT(DISTINCT CustomerID), 0) AS Sales_Per_Customer
FROM sales;


-- 7. Gross Sales and Total Discount
SELECT
    SUM(Quantity * UnitPrice) AS Gross_Sales,
    SUM(Quantity * UnitPrice * DiscountPct) AS Total_Discount
FROM sales;


-- 8. Order Status Analysis
SELECT
    OrderStatus,
    COUNT(DISTINCT ï»¿OrderID) AS Total_Orders,
    SUM(SalesAmount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY OrderStatus;


-- 9. Return and Cancellation Rate
SELECT
    COUNT(DISTINCT CASE WHEN OrderStatus = 'Returned'
        THEN ï»¿OrderID END) * 100.0 /
        NULLIF(COUNT(DISTINCT ï»¿OrderID), 0) AS Return_Rate,

    COUNT(DISTINCT CASE WHEN OrderStatus = 'Cancelled'
        THEN ï»¿OrderID END) * 100.0 /
        NULLIF(COUNT(DISTINCT ï»¿OrderID), 0) AS Cancellation_Rate
FROM sales;


-- 10. Delivered Sales, Profit and Orders
SELECT
    SUM(SalesAmount) AS Delivered_Sales,
    SUM(Profit) AS Delivered_Profit,
    COUNT(DISTINCT ï»¿OrderID) AS Delivered_Orders
FROM sales
WHERE OrderStatus = 'Delivered';
