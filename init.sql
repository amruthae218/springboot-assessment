-- Complete Database Initialization Script
-- This script creates and populates the database for testing the webhook SQL query

-- ==========================================
-- SCHEMA CREATION
-- ==========================================

-- Drop tables if they exist (for clean testing)
DROP TABLE IF EXISTS EMPLOYEE;
DROP TABLE IF EXISTS DEPARTMENT;

-- Create DEPARTMENT table
CREATE TABLE DEPARTMENT (
    DEPARTMENT_ID INT PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR(100) NOT NULL
);

-- Create EMPLOYEE table
CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(50) NOT NULL,
    LAST_NAME VARCHAR(50) NOT NULL,
    DEPARTMENT INT NOT NULL,
    DOB DATE NOT NULL,
    FOREIGN KEY (DEPARTMENT) REFERENCES DEPARTMENT(DEPARTMENT_ID)
);

-- ==========================================
-- SAMPLE DATA INSERTION
-- ==========================================

-- Insert departments
INSERT INTO DEPARTMENT (DEPARTMENT_ID, DEPARTMENT_NAME) VALUES
(1, 'Engineering'),
(2, 'Marketing'),
(3, 'Sales'),
(4, 'HR'),
(5, 'Finance');

-- Insert employees with various birth dates for testing age comparison
INSERT INTO EMPLOYEE (EMP_ID, FIRST_NAME, LAST_NAME, DEPARTMENT, DOB) VALUES
(1, 'John', 'Smith', 1, '1990-05-15'),
(2, 'Sarah', 'Johnson', 1, '1988-12-03'),
(3, 'Michael', 'Brown', 1, '1995-08-22'),
(4, 'Emily', 'Davis', 2, '1992-03-10'),
(5, 'David', 'Wilson', 2, '1985-11-28'),
(6, 'Lisa', 'Anderson', 2, '1993-07-14'),
(7, 'Robert', 'Taylor', 3, '1987-04-05'),
(8, 'Jennifer', 'Martinez', 3, '1991-09-18'),
(9, 'William', 'Garcia', 3, '1989-01-25'),
(10, 'Amanda', 'Rodriguez', 4, '1994-06-30'),
(11, 'James', 'Miller', 4, '1986-02-12'),
(12, 'Jessica', 'Thompson', 5, '1996-10-08'),
(13, 'Christopher', 'White', 5, '1984-12-20'),
(14, 'Ashley', 'Clark', 5, '1990-03-15'),
(15, 'Daniel', 'Lewis', 1, '1983-08-07');

-- ==========================================
-- TEST QUERY (Question 2 Solution)
-- ==========================================

-- For each employee, count how many department colleagues are younger than them
SELECT 
  e.EMP_ID,
  e.FIRST_NAME,
  e.LAST_NAME,
  d.DEPARTMENT_NAME,
  (
    SELECT COUNT(*)
    FROM EMPLOYEE e2
    WHERE
      e2.DEPARTMENT = e.DEPARTMENT
      AND e2.DOB > e.DOB
  ) AS YOUNGER_EMPLOYEES_COUNT
FROM 
  EMPLOYEE e
JOIN 
  DEPARTMENT d
  ON e.DEPARTMENT = d.DEPARTMENT_ID
ORDER BY 
  e.EMP_ID DESC;

-- ==========================================
-- VERIFICATION QUERIES
-- ==========================================

-- Verify data was inserted correctly
SELECT 'DEPARTMENT' as table_name, COUNT(*) as row_count FROM DEPARTMENT
UNION ALL
SELECT 'EMPLOYEE' as table_name, COUNT(*) as row_count FROM EMPLOYEE;

-- Show sample data
SELECT 'Sample Department Data:' as info;
SELECT * FROM DEPARTMENT ORDER BY DEPARTMENT_ID;

SELECT 'Sample Employee Data:' as info;
SELECT e.EMP_ID, e.FIRST_NAME, e.LAST_NAME, d.DEPARTMENT_NAME, e.DOB 
FROM EMPLOYEE e 
JOIN DEPARTMENT d ON e.DEPARTMENT = d.DEPARTMENT_ID 
ORDER BY e.EMP_ID;
