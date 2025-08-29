-- Sample Data for Webhook Application Testing
-- This script populates the tables with test data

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
