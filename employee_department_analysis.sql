PART 1: CREATE TABLE
CREATE TABLE Employees (
    EmployeeID INTEGER PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    City VARCHAR(30)
);

-- PART 2: INSERT DATA
INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, Salary, City)
VALUES
(1, 'John', 'Smith', 'IT', 4500, 'Nicosia'),
(2, 'Mary', 'Brown', 'HR', 3500, 'Limassol'),
(3, 'David', 'Wilson', 'IT', 5200, 'Nicosia'),
(4, 'Sarah', 'Taylor', 'Finance', 4800, 'Larnaca'),
(5, 'James', 'Anderson', 'HR', 3200, 'Nicosia'),
(6, 'Emma', 'Thomas', 'Finance', 5500, 'Limassol'),
(7, 'Daniel', 'White', 'IT', 6000, 'Larnaca'),
(8, 'Sophia', 'Martin', 'HR', 4000, 'Limassol'),
(9, 'Michael', 'Lee', 'Finance', 4300, 'Nicosia'),
(10, 'Olivia', 'Harris', 'IT', 5000, 'Nicosia');

-- PART 3: SELECT STATEMENTS
-- 3.1 Retrieve all employees
SELECT * FROM Employees;

-- 3.2 Retrieve first and last names
SELECT FirstName, LastName
FROM Employees;

-- 3.3 Employees in the IT department
SELECT * FROM Employees
WHERE Department = 'IT';

-- 3.4 Employees earning more than 4500
SELECT * FROM Employees
WHERE Salary > 4500;

-- 3.5 Employees living in Nicosia
SELECT * FROM Employees
WHERE City = 'Nicosia';

-- 3.6 Employees earning between 3500 and 5000
SELECT * FROM Employees
WHERE Salary BETWEEN 3500 AND 5000;

-- 3.7 Employees in HR or Finance
SELECT * FROM Employees
WHERE Department = 'HR'
   OR Department = 'Finance';

-- PART 4: ALTER TABLE
-- 4.1 Add Email column
ALTER TABLE Employees
ADD COLUMN Email VARCHAR(50);

-- 4.2 Add HireYear column
ALTER TABLE Employees
ADD COLUMN HireYear INTEGER;

-- 4.3 Rename table from Employees to Staff
ALTER TABLE Employees
RENAME TO Staff;

-- 4.4 Verify renamed table
SELECT * FROM Staff;

-- PART 5: DELETE DATA
-- 5.1 Delete employee with ID 5
DELETE FROM Staff
WHERE EmployeeID = 5;

-- 5.2 Delete employees living in Larnaca
DELETE FROM Staff
WHERE City = 'Larnaca';

-- 5.3 Verify remaining records
SELECT * FROM Staff;

-- PART 6: ORDER BY
-- 6.1 Sort by salary ascending
SELECT * FROM Staff
ORDER BY Salary ASC;

-- 6.2 Sort by salary descending
SELECT * FROM Staff
ORDER BY Salary DESC;

-- 6.3 Sort by first name alphabetically
SELECT * FROM Staff
ORDER BY FirstName ASC;

-- 6.4 Sort by salary descending (repeat check)
SELECT * FROM Staff
ORDER BY Salary DESC;

-- PART 7: GROUP BY & AGGREGATE FUNCTIONS
-- 7.1 Employee count per department
SELECT Department, COUNT(*) AS EmployeeCount
FROM Staff
GROUP BY Department;

-- 7.2 Average salary per department
SELECT Department, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY Department;

-- 7.3 Total salary per department
SELECT Department, SUM(Salary) AS TotalSalary
FROM Staff
GROUP BY Department;

-- 7.4 Maximum salary per department
SELECT Department, MAX(Salary) AS MaximumSalary
FROM Staff
GROUP BY Department;

-- 7.5 Minimum salary per department
SELECT Department, MIN(Salary) AS MinimumSalary
FROM Staff
GROUP BY Department;

-- PART 8: HAVING
-- 8.1 Departments with more than 2 employees
SELECT Department, COUNT(*) AS EmployeeCount
FROM Staff
GROUP BY Department
HAVING COUNT(*) > 2;

-- 8.2 Departments with average salary above 4500
SELECT Department, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY Department
HAVING AVG(Salary) > 4500;

-- 8.3 Departments with total salary above 10000
SELECT Department, SUM(Salary) AS TotalSalary
FROM Staff
GROUP BY Department
HAVING SUM(Salary) > 10000;

-- 8.4 Departments with maximum salary above 5000
SELECT Department, MAX(Salary) AS MaximumSalary
FROM Staff
GROUP BY Department
HAVING MAX(Salary) > 5000;

-- PART 9: COMBINED SQL CHALLENGES
-- 9.1 Average salary per department, sorted highest to lowest
SELECT Department, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY Department
ORDER BY AverageSalary DESC;

-- 9.2 Departments with at least 3 employees and average salary above 4000
SELECT Department, COUNT(*) AS EmployeeCount, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY Department
HAVING COUNT(*) >= 3
   AND AVG(Salary) > 4000;

-- 9.3 Employee count per city
SELECT City, COUNT(*) AS EmployeeCount
FROM Staff
GROUP BY City;

-- 9.4 Department with the highest total salary
SELECT Department, SUM(Salary) AS TotalSalary
FROM Staff
GROUP BY Department
ORDER BY TotalSalary DESC
LIMIT 1;

-- 9.5 Employee count in departments where average salary exceeds 4000
SELECT Department, COUNT(*) AS EmployeeCount
FROM Staff
GROUP BY Department
HAVING AVG(Salary) > 4000;
