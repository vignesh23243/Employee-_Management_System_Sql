-- Basic Queries for Employee Management System

-- 1. Show all employees
SELECT * FROM Employee;

-- 2. Show all departments
SELECT * FROM Department;

-- 3. Show employees with department names
SELECT e.EmpName, d.DeptName
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID;

-- 4. Show employees earning more than 50,000
SELECT EmpName, Salary
FROM Employee
WHERE Salary > 50000;

-- 5. Show employees absent on 2025-09-01
SELECT e.EmpName, a.Status
FROM Employee e
JOIN Attendance a ON e.EmpID = a.EmpID
WHERE a.WorkDate = '2025-09-01' AND a.Status = 'Absent';