-- Query: First 10 Orders
-- Business Question: What do the raw order records look like?
-- Technique: Basic SELECT with LIMIT
-- Output Grain: Order-level

SELECT *
FROM orders1
LIMIT 10;
