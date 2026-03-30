-- Query: Orders Per Month (Descending)
-- Business Question: How do order volumes trend over time?
-- Technique: strftime() for date grouping, COUNT(), GROUP BY
-- Output Grain: Month-level

SELECT 
    strftime('%Y-%m', orderdate) AS YearMonth,
    COUNT(OrderID) AS total_orders
FROM orders1
GROUP BY strftime('%Y-%m', orderdate)
ORDER BY strftime('%Y-%m', orderdate) DESC;
