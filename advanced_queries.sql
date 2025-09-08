-- Advanced Queries for Employee Management System

-- 1. Find highest salary employee
SELECT EmpName, Salary
FROM Employee
ORDER BY Salary DESC
LIMIT 1;

-- 2. Find youngest employee
SELECT EmpName, DOB
FROM Employee
ORDER BY DOB DESC
LIMIT 1;

-- 3. Find department-wise average salary
SELECT d.DeptName, AVG(e.Salary) AS AvgSalary
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName;

-- 4. Count employees in each department
SELECT d.DeptName, COUNT(e.EmpID) AS EmployeeCount
FROM Department d
LEFT JOIN Employee e ON d.DeptID = e.DeptID
GROUP BY d.DeptName;

-- 5. Show top 3 highest paid employees
SELECT EmpName, Salary
FROM Employee
ORDER BY Salary DESC
LIMIT 3;

-- 6. Find department with maximum employees
SELECT d.DeptName, COUNT(e.EmpID) AS EmployeeCount
FROM Department d
JOIN Employee e ON d.DeptID = e.DeptID
GROUP BY d.DeptName
ORDER BY EmployeeCount DESC
LIMIT 1;

-- 7. Attendance percentage of each employee
SELECT e.EmpName,
       (SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS AttendancePercentage
FROM Employee e
JOIN Attendance a ON e.EmpID = a.EmpID
GROUP BY e.EmpName;