
-- ELEVATE LABS TASK 3
-- SQL FOR DATA ANALYSIS

-- 1. Display all records
SELECT * FROM sales;

-- 2. Filter sales above 10000
SELECT * FROM sales
WHERE net_sales_inr > 10000;

-- 3. Sort sales descending
SELECT order_id, product_name, net_sales_inr
FROM sales
ORDER BY net_sales_inr DESC;

-- 4. Aggregate functions
SELECT SUM(net_sales_inr) AS total_sales,
       AVG(net_sales_inr) AS average_sales,
       COUNT(*) AS total_orders
FROM sales;

-- 5. Sales by region
SELECT region, SUM(net_sales_inr) AS total_sales,
       COUNT(*) AS total_orders
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Sales by category
SELECT category, SUM(net_sales_inr) AS category_sales,
       AVG(net_sales_inr) AS average_sales
FROM sales
GROUP BY category
ORDER BY category_sales DESC;

-- 7. Sales by payment mode
SELECT payment_mode, COUNT(*) AS transactions,
       SUM(net_sales_inr) AS total_sales
FROM sales
GROUP BY payment_mode;

-- 8. Create second table for JOINs (if not already present)
CREATE TABLE IF NOT EXISTS sales_reps AS
SELECT DISTINCT sales_rep FROM sales;

-- 9. INNER JOIN
SELECT s.order_id, s.sales_rep, s.region,
       s.net_sales_inr
FROM sales s
INNER JOIN sales_reps r
ON s.sales_rep = r.sales_rep;

-- 10. LEFT JOIN
SELECT s.order_id, s.sales_rep,
       r.sales_rep AS matched_rep
FROM sales s
LEFT JOIN sales_reps r
ON s.sales_rep = r.sales_rep;

-- 11. RIGHT JOIN
SELECT s.order_id, r.sales_rep
FROM sales s
RIGHT JOIN sales_reps r
ON s.sales_rep = r.sales_rep;

-- 12. Subquery
SELECT order_id, product_name, net_sales_inr
FROM sales
WHERE net_sales_inr > (
    SELECT AVG(net_sales_inr) FROM sales
);

-- 13. Create analytical view
CREATE VIEW IF NOT EXISTS regional_sales AS
SELECT region, COUNT(*) AS total_orders,
       SUM(net_sales_inr) AS total_sales,
       AVG(net_sales_inr) AS average_sales
FROM sales
GROUP BY region;

-- 14. Display view
SELECT * FROM regional_sales;

-- 15. Create index
CREATE INDEX IF NOT EXISTS idx_sales_region
ON sales(region);

-- 16. Verify index
PRAGMA index_list('sales');
