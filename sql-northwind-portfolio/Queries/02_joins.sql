-- Query: Products with Category Names
-- Business Question: What category does each product belong to?
-- Technique: LEFT JOIN
-- Output Grain: Product-level

SELECT 
    p.ProductID,
    p.ProductName,
    p.CategoryID,
    c.CategoryName
FROM products AS p
LEFT JOIN categories AS c
    ON p.CategoryID = c.CategoryID;


-- Query: Orders with Customer Names
-- Business Question: Which customers placed which orders?
-- Technique: LEFT JOIN
-- Output Grain: Order-level

SELECT 
    o.OrderID,
    o.CustomerID,
    c.CompanyName
FROM orders1 AS o
LEFT JOIN customers AS c
    ON o.CustomerID = c.CustomerID;


-- Query: Orders with Shipper Names
-- Business Question: Which shipping company handled each order?
-- Technique: LEFT JOIN
-- Output Grain: Order-level

SELECT 
    o.OrderID,
    o.ShipVia,
    s.CompanyName
FROM orders1 AS o
LEFT JOIN shippers AS s
    ON o.ShipVia = s.ShipperID;


-- Query: Orders with Employee Names
-- Business Question: Which employee handled each order?
-- Technique: LEFT JOIN
-- Output Grain: Order-level

SELECT 
    o.OrderID,
    o.EmployeeID,
    e.FirstName,
    e.LastName
FROM orders1 AS o
LEFT JOIN employees AS e
    ON o.EmployeeID = e.EmployeeID;
