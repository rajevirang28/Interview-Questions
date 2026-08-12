-- 1. Sales report is taking 15 minutes to load. How would you identify the bottleneck and optimize the query?
-- First, I would inspect the execution plan to identitfy expensive operations such as full table scans, large joins, sorting, or aggregations. Then I would check whether appropriate indexes exit on cloumns used in WHERE, JOIN, and ORDER BY. I would also avoid SELECT *, reduce unncessary joins, filter data as early as possible, and check whether functions are preventing index usage, Finally I would compare the execution time before and after optimization.
SELECT
    customer_id,
    SUM(sales) AS total_sales
FROM orders
WHERE order_data >= '2026-01-01'
GROUP BY customer_id;

-- 2. A customer appears multiple times in your table. How would you return only the latest record?
WITH ranked_customers AS (
    SELECT *,
        ROW_NUMBER() OVER(
            PARTITION BY customer_id
            ORDER BY updated_at DESC
        ) AS rn
    FROM customers
)
SELECT *
FROM ranked_customers
WHERE rn = 1;
-- I would use ROW_NUMBER() partitioned by customer ID and ordered by the update timestamp in descending order. Then I would filter for row number 1.

-- 3. Find the second highest salary without using TOP or LIMIT.