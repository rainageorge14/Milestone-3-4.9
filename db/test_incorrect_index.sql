-- Test Query 1: With INCORRECT index (salary, department)
-- This query filters on department FIRST, then salary
-- But the index is ordered (salary, department)
-- Therefore, the index is NOT effective for this query

EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE department = 'Sales'
AND salary > 50000;

-- Test Query 2: Another example with the incorrect index
EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE department = 'Engineering'
AND salary >= 70000;
