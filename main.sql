/******************************************************************************
Welcome to GDB Online.
GDB online is an online compiler and debugger tool for C, C++, Python, Java, PHP, Ruby, Perl,
C#, OCaml, VB, Swift, Pascal, Fortran, Haskell, Objective-C, Assembly, HTML, CSS, JS, SQLite, Prolog.
Code, Compile, Run and Debug online from anywhere in world.

*******************************************************************************/
/* Enter your sql queries here */


CREATE TABLE Employees(
    ID INTEGER PRIMARY KEY,
    Name VARCHAR(100),
    DivisionID INTEGER,
    ManagerID INTEGER,
    Salary DECIMAL(10,2)
);

-- Add an employee
INSERT INTO Employees
VALUES (1, 'John Smith', 101, 10, 75000.00);

-- Remove an employee
DELETE FROM Employees
WHERE ID = 1;

-- Find the highest earner
SELECT * FROM Employees
ORDER BY Salary DESC
LIMIT 1;

-- Calculate average salary by division
SELECT DivisionID, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DivisionID;

-- Sort employees by salary
SELECT * FROM Employees
ORDER BY Salary DESC;

-- Update an employee's salary
UPDATE Employees
SET Salary = 85000.00
WHERE ID = 1;

-- Calculate total company payroll
SELECT SUM(Salary) AS TotalPayroll
FROM Employees;

-- Assign employee positions based on salary
SELECT
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Position,
    Name,
    Salary
FROM Employees
ORDER BY Salary DESC;
