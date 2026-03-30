-- Query: Orders Per Customer
-- Business Question: How many orders has each customer placed?
-- Technique: COUNT(), GROUP BY
-- Output Grain: Customer-level

SELECT 
    o.CustomerID,
    c.CompanyName,
    COUNT(o.OrderID) AS total_orders
FROM orders1 AS o
LEFT JOIN customers AS c
    ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, c.CompanyName
ORDER BY total_orders DESC;


-- Query: Top 5 Customers by Order Count
-- Business Question: Which customers place the most orders?
-- Technique: COUNT(), ORDER BY DESC, LIMIT
-- Output Grain: Customer-level

SELECT 
    o.CustomerID,
    c.CompanyName,
    COUNT(o.OrderID) AS total_orders
FROM orders1 AS o
LEFT JOIN customers AS c
    ON o.Customer