-- Query: Orders Per Month
-- Business Question: How many orders are placed each month?
-- Technique: strftime() for date grouping, COUNT(), GROUP BY
-- Output Grain: Month-level

SELECT 
    strftime('%Y-%m', orderdate) AS YearMonth,
    COUNT(OrderID) AS total_orders
FROM orders1
GROUP BY strftime('%Y-%m', orderdate)
ORDER BY strftime('%Y-%m', orderdate) DESC;


-- Query: Order Totals Grouped by Product
-- Business Question: How much revenue does each product generate?
-- Technique: SUM(UnitPrice * Quantity), GROUP BY
-- Output Grain: Product-level

SELECT 
    od.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS total_amount
FROM order_details AS od
LEFT JOIN products AS p
    ON od.ProductID = p.ProductID
GROUP BY od.ProductID, p.ProductName
ORDER BY total_amount DESC;
