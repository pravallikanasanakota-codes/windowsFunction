-- ============================================
-- Task 15: Window Functions for Advanced Analytics
-- ============================================

--  Create Employees Table

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

--  Insert Sample Data

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 60000, '2021-01-10'),
(2, 'Neha', 'IT', 75000, '2020-03-15'),
(3, 'Raj', 'IT', 75000, '2022-07-01'),
(4, 'Priya', 'HR', 50000, '2019-11-20'),
(5, 'Ankit', 'HR', 65000, '2021-05-30'),
(6, 'Sara', 'Finance', 70000, '2020-09-25'),
(7, 'John', 'Finance', 72000, '2022-02-14'),
(8, 'Kavya', 'Finance', 70000, '2023-01-05');

-- ============================================
--  ROW_NUMBER() - Unique ranking in each department
-- ============================================

SELECT 
    emp_id,
    emp_name,
    department,
    salary,
    ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_num
FROM employees;

-- ============================================
--  RANK() vs DENSE_RANK()
-- ============================================

SELECT 
    emp_name,
    department,
    salary,
    RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rank_value,
    DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dense_rank_value
FROM employees;

-- ============================================
--  Running Total of Salary per Department
-- ============================================

SELECT 
    emp_name,
    department,
    salary,
    SUM(salary) OVER (
        PARTITION BY department 
        ORDER BY salary 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM employees;

-- ============================================
--  Compare Previous Salary using LAG()
-- ============================================

SELECT 
    emp_name,
    department,
    salary,
    LAG(salary) OVER (PARTITION BY department ORDER BY salary) AS previous_salary
FROM employees;

-- ============================================
--  Compare Next Salary using LEAD()
-- ============================================

SELECT 
    emp_name,
    department,
    salary,
    LEAD(salary) OVER (PARTITION BY department ORDER BY salary) AS next_salary
FROM employees;

-- ============================================
-- Using Window Function with Subquery (Top 2 Salaries per Department)
-- ============================================

SELECT *
FROM (
    SELECT 
        emp_name,
        department,
        salary,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rn
    FROM employees
) AS ranked
WHERE rn <= 2;

-- ============================================
--  Overall Department Salary Average without GROUP BY
-- ============================================

SELECT 
    emp_name,
    department,
    salary,
    AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary
FROM employees;
