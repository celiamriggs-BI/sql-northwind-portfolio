-- Query: Orders Grouped by Employee
-- Business Question: How many orders has each employee handled?
-- Technique: COUNT(), GROUP BY
-- Output Grain: Employee-level

SELECT 
    o.EmployeeID,
    e.FirstName,
    e.LastName,
    COUNT(o.OrderID) AS total_orders
FROM orders1 AS o
LEFT JOIN employees AS e
    ON o.EmployeeID = e.EmployeeID
GROUP BY o.EmployeeID, e.FirstName, e.LastName
ORDER BY total_orders DESC;


-- Query: Top 5 Employees by Order Count
-- Business Question: Which employees handle the most