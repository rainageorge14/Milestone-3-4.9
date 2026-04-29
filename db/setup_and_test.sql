-- Setup script for index optimization investigation

-- Drop database if it exists
DROP DATABASE IF EXISTS employee_reporting;

-- Create database
CREATE DATABASE employee_reporting;

-- Connect to the database
\c employee_reporting

-- Create employees table
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC,
    hire_date DATE
);

-- Insert sample data
INSERT INTO employees (name, department, salary, hire_date) VALUES
('Alice', 'Sales', 60000, '2020-01-15'),
('Bob', 'Engineering', 75000, '2019-03-20'),
('Charlie', 'Sales', 55000, '2021-06-10'),
('David', 'HR', 50000, '2018-11-05'),
('Eve', 'Engineering', 80000, '2020-07-22'),
('Frank', 'Sales', 45000, '2022-02-12'),
('Grace', 'Engineering', 72000, '2019-12-30'),
('Heidi', 'HR', 48000, '2021-04-18');

-- Create INCORRECT composite index (salary first, then department)
CREATE INDEX idx_salary_department ON employees(salary, department);

-- Show the incorrect index
\d employees
