/* ============================================================
   TASK 10: Creating and Using SQL Views
   Tables:
   - employees(emp_id, name, email, department, salary, hire_date, created_at, department_id)
   - departments(department_id, department_name, location)
   - students(id, name, email, age, created_at, mobile_number)
   ============================================================ */
   
USE intern_training_db;

-- 0) (Optional) check base tables quickly
SELECT * FROM employees LIMIT 5;
SELECT * FROM departments LIMIT 5;
SELECT * FROM students LIMIT 5;

-- 1) Complex query joining employees and departments
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.salary,
    e.hire_date,
    e.department_id,
    d.department_name,
    d.location
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 2) Convert above query into a VIEW
CREATE OR REPLACE VIEW vw_employee_department AS
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.salary,
    e.hire_date,
    e.department_id,
    d.department_name,
    d.location
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 3) Query data directly from the created view
SELECT * FROM vw_employee_department;

-- 4) Apply filtering and sorting on the view
-- Example: Employees in a specific location ordered by salary (high to low)
SELECT emp_id, name, department_name, location, salary
FROM vw_employee_department
WHERE location = 'Hyderabad'          -- change if needed
ORDER BY salary DESC;

-- Example: Employees with salary above 50000 ordered by hire_date
SELECT emp_id, name, department_name, salary, hire_date
FROM vw_employee_department
WHERE salary > 50000
ORDER BY hire_date ASC;

-- 5) Views for security & simplicity
-- Create a "public" view that hides sensitive columns (email)
-- (In enterprises, this is common for analysts/reporting users)
CREATE OR REPLACE VIEW vw_employee_public AS
SELECT
    emp_id,
    name,
    department_name,
    location,
    salary,
    hire_date
FROM vw_employee_department;

SELECT * FROM vw_employee_public;

-- 6) Attempt inserting data through views + limitations
-- NOTE:
-- In MySQL, inserting through a view is allowed ONLY if the view is updatable.
-- Views containing JOIN are usually NOT updatable -> insert fails.
-- We'll demonstrate both cases.

-- 6A) Try insert into JOIN-based view (likely fails)
-- Uncomment to test:
-- INSERT INTO vw_employee_department (emp_id, name, email, salary, hire_date, department_id)
-- VALUES (999, 'Test User', 'test@example.com', 60000, '2025-01-01', 1);

-- 6B) Create an updatable view on a SINGLE table (employees) and insert through it
CREATE OR REPLACE VIEW vw_it_employees AS
SELECT emp_id, name, email, department, salary, hire_date, department_id
FROM employees
WHERE department = 'IT'
WITH CHECK OPTION;

-- Insert using updatable view (will insert into employees table)
-- Only works if it satisfies WHERE condition (department='IT') because of CHECK OPTION
-- If emp_id is AUTO_INCREMENT, you can omit it.
INSERT INTO vw_it_employees (name, email, department, salary, hire_date, department_id)
VALUES ('IT Insert Demo', 'itdemo@example.com', 'IT', 55000, '2025-01-15', 1);

-- Confirm it appears in view (and employees table)
SELECT * FROM vw_it_employees ORDER BY emp_id DESC;

-- 7) Drop and recreate views safely
DROP VIEW IF EXISTS vw_employee_public;
DROP VIEW IF EXISTS vw_it_employees;
DROP VIEW IF EXISTS vw_employee_department;

-- Recreate main view again (safe pattern)
CREATE OR REPLACE VIEW vw_employee_department AS
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.salary,
    e.hire_date,
    e.department_id,
    d.department_name,
    d.location
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 8) Map views to reporting dashboards (dashboard-friendly views)
-- Example dashboard view: department summary metrics
CREATE OR REPLACE VIEW vw_department_salary_dashboard AS
SELECT
    d.department_id,
    d.department_name,
    d.location,
    COUNT(e.emp_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS avg_salary,
    ROUND(MIN(e.salary), 2) AS min_salary,
    ROUND(MAX(e.salary), 2) AS max_salary
FROM departments d
LEFT JOIN employees e
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name, d.location;

-- Query dashboard view
SELECT * FROM vw_department_salary_dashboard
ORDER BY avg_salary DESC;
