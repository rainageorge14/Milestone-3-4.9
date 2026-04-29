-- Drop the incorrect index
DROP INDEX IF EXISTS idx_salary_department;

-- Create the CORRECT composite index
-- Now with department FIRST (as it's filtered first)
-- and salary SECOND (for range query)
CREATE INDEX idx_department_salary ON employees(department, salary);

-- Verify the index was created
\d employees
