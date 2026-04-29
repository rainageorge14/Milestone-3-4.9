-- Test Query 1: With CORRECT index (department, salary)
-- This query filters on department FIRST, then salary
-- Now the index matches the query filter pattern
-- The index IS effective for this query

EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE department = 'Sales'
AND salary > 50000;

-- Test Query 2: With CORRECT index
EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE department = 'Engineering'
AND salary >= 70000;
