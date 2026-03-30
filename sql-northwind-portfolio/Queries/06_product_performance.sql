-- Query: Top 5 Products by Revenue
-- Business Question: Which products generate the most revenue?
-- Technique: SUM(UnitPrice * Quantity), GROUP BY
-- Output Grain: Product-level

SELECT 
    od.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS total_revenue
FROM order_details AS od
LEFT JOIN products AS p
    ON od.ProductID = p.ProductID
GROUP BY od.ProductID, p.ProductName
ORDER BY total_revenue DESC
LIMIT 5;


-- Query: Top 10 Products Sold by Quantity
-- Business Question: Which products are sold most frequently?
-- Technique: SUM(Quantity), GROUP BY, ORDER BY DESC
-- Output Grain: Product-level

SELECT 
    od.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS total_quantity_sold
FROM order_details AS od
LEFT JOIN products AS p
    ON od.ProductID = p.ProductID
GROUP BY od.ProductID, p.ProductName
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- Query: Total Revenue by Category
-- Business Question: Which product categories generate the most revenue?
-- Technique: SUM(UnitPrice * Quantity), GROUP BY
-- Output Grain: Category-level

SELECT 
    c.CategoryName,
    SUM(od.UnitPrice * od.Quantity) AS total_revenue
FROM order_details AS od
LEFT JOIN products AS p
    ON od.ProductID = p.ProductID
LEFT JOIN categories AS c
    ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY total_revenue DESC;
