-- Tool used: VS Code with SQLTools + SQLTools SQLite Driver
-- Database: bais_sqlite_lab.db
-- Validation: Each query was run directly against the database and results
--             were verified by spot-checking row counts and totals against
--             the raw tables (customers, orders, order_items, products, employees).

-- ============================================================
-- TASK 1: Top 5 Customers by Total Spend
-- ============================================================
-- Logic: Join customers -> orders -> order_items, multiply
--        quantity x unit_price for each line item, sum per customer.
--        All order statuses included per assignment instructions.
SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(oi.quantity * oi.unit_price)   AS total_spend
FROM customers c
JOIN orders o        ON o.customer_id = c.id
JOIN order_items oi  ON oi.order_id   = o.id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;

-- ============================================================
-- TASK 2: Total Revenue by Product Category (All Orders)
-- ============================================================
-- Logic: Join order_items -> products, sum quantity x unit_price
--        grouped by product category.
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN products p ON p.id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- TASK 2 VARIANT: Delivered Orders Only
-- Reason: Filtering to 'Delivered' gives a conservative realized-revenue
--         view, excluding orders that may be cancelled, pending, or returned.
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN orders o   ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- ============================================================
-- TASK 3: Employees Earning Above Their Department Average
-- ============================================================
-- Logic: A subquery calculates the average salary per department.
--        The outer query joins each employee to their department average
--        and filters to only those earning strictly above it.
SELECT
    e.first_name,
    e.last_name,
    d.name                        AS department,
    e.salary,
    ROUND(dept_avg.avg_salary, 2) AS dept_avg_salary
FROM employees e
JOIN departments d ON d.id = e.department_id
JOIN (
    SELECT department_id,
           AVG(salary) AS avg_salary
    FROM   employees
    GROUP BY department_id
) AS dept_avg ON dept_avg.department_id = e.department_id
WHERE e.salary > dept_avg.avg_salary
ORDER BY d.name, e.salary DESC;

-- ============================================================
-- TASK 4: Cities with the Most Gold Loyalty Customers
-- ============================================================
-- Logic: Filter customers to Gold loyalty level, count per city,
--        sort descending by count with city name as tie-breaker.
SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city ASC;

-- TASK 4 EXTENSION: Full Loyalty Distribution by City
-- Shows Gold, Silver, and Bronze counts side by side per city.
SELECT
    city,
    SUM(CASE WHEN loyalty_level = 'Gold'   THEN 1 ELSE 0 END) AS gold_count,
    SUM(CASE WHEN loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver_count,
    SUM(CASE WHEN loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze_count,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY gold_count DESC, city ASC;