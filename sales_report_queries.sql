-- ==============================================================================
-- CartGrid: End-of-Month Executive Sales Report
-- Analyst: Waheed Ahmed Mohamed Mahmoud, Junior Database Analyst
-- ==============================================================================
-- SETUP COMPLETE: cartgrid_setup.sql was run successfully. The customers (20 rows),
-- products (15 rows) and orders (50 rows) tables were created with SERIAL primary
-- keys and populated with the sample data. Basic CRUD commands (INSERT, SELECT,
-- UPDATE, DELETE) were tested against all three tables.
-- ==============================================================================


-- ------------------------------------------------------------------------------
-- QUERY 1: Consolidated sales report (exported to report_export.csv)
-- High-value customers (total purchases > $50) with COMPLETED orders in
-- the Tech product categories.
--
-- Note: the 'status' column lives in the orders table (alias O), not in products,
-- and its stored value is 'Completed' (capital C). The category filter uses the
-- % wildcard so that it matches 'Tech - Laptops', 'Tech - Audio', etc.
-- ------------------------------------------------------------------------------
SELECT
    C.first_name,
    C.last_name,
    SUM(P.price) AS total_sales
FROM customers C
INNER JOIN orders O
    ON C.id = O.customer_id
INNER JOIN products P
    ON O.product_id = P.id
WHERE O.status = 'Completed'
  AND P.category LIKE 'Tech%'
GROUP BY
    C.first_name,
    C.last_name
HAVING SUM(P.price) > 50
ORDER BY
    total_sales DESC;


-- ------------------------------------------------------------------------------
-- QUERY 2: Data quality check - orphan orders
-- Finds orders whose customer_id does not exist in the customers table.
-- A LEFT JOIN keeps every order; when no customer matches, C.id comes back NULL.
-- ------------------------------------------------------------------------------
SELECT
    O.id AS order_id,
    O.order_date,
    O.customer_id
FROM orders O
LEFT JOIN customers C
    ON O.customer_id = C.id
WHERE C.id IS NULL;
