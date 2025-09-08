-- Practice Questions for Employee Management System

-- Q1: Show employees whose salary is between 40,000 and 60,000
SELECT EmpName, Salary
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;

-- Q2: Show employees working in IT department
SELECT e.EmpName, d.DeptName
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
WHERE d.DeptName = 'IT';

-- Q3: Show employees born after 1997
SELECT EmpName, DOB
FROM Employee
WHERE DOB > '1997-01-01';

-- Q4: Show employees present on 2025-09-02
SELECT e.EmpName, a.Status
FROM Employee e
JOIN Attendance a ON e.EmpID = a.EmpID
WHERE a.WorkDate = '2025-09-02' AND a.Status = 'Present';

-- Q5: Show departments with average salary more than 55,000
SELECT d.DeptName, AVG(e.Salary) AS AvgSalary
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName
HAVING AvgSalary > 55000;

-- Q6: Show employees whose name starts with 'A'
SELECT EmpName
FROM Employee
WHERE EmpName LIKE 'A%';

-- Q7: Show departments which have no employees
SELECT d.DeptName
FROM Department d
LEFT JOIN Employee e ON d.DeptID = e.DeptID
WHERE e.EmpID IS NULL;