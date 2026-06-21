CREATE DATABASE EmployeeManagement_Project;
go
use EmployeeManagement_Project;
go

CREATE TABLE Departments(
DepartmentID INT PRIMARY KEY,
DepartmentName VARCHAR(50)
);
INSERT INTO Departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Sales'),
(5,'Marketing');
select*from Departments;

CREATE TABLE Employees(
EmployeeID INT PRIMARY KEY,
EmployeeName VARCHAR(100),
Gender VARCHAR(10),
DepartmentID INT,
Salary DECIMAL(10,2),
HireDate DATE,
City VARCHAR(50),
FOREIGN KEY (DepartmentID)REFERENCES
Departments(departmentID)
);
INSERT INTO Employees VALUES
(101,'Rahul','Male',1,55000,'2022-01-15','Hyderabad'),
(102,'Priya','Female',2,45000,'2021-05-20','Bangalore'),
(103,'Amit','Male',3,60000,'2020-08-10','Mumbai'),
(104,'Sneha','Female',1,58000,'2023-02-05','Chennai'),
(105,'Karan','Male',4,48000,'2021-11-25','Delhi'),
(106,'Anjali','Female',5,52000,'2022-03-18','Pune'),
(107,'Rohit','Male',1,62000,'2020-09-12','Hyderabad'),
(108,'Neha','Female',2,47000,'2021-06-15','Bangalore'),
(109,'Arjun','Male',3,65000,'2019-12-01','Mumbai'),
(110,'Pooja','Female',4,50000,'2022-07-22','Delhi'),
(111,'Vikram','Male',5,54000,'2023-01-10','Pune'),
(112,'Divya','Female',1,61000,'2020-04-30','Chennai'),
(113,'Manoj','Male',2,46000,'2021-08-14','Hyderabad'),
(114,'Kavya','Female',3,67000,'2019-10-05','Mumbai'),
(115,'Suresh','Male',4,49000,'2022-05-19','Delhi'),
(116,'Asha','Female',5,53000,'2021-09-09','Bangalore'),
(117,'Nikhil','Male',1,64000,'2020-02-11','Hyderabad'),
(118,'Meena','Female',2,48000,'2023-03-17','Chennai'),
(119,'Rakesh','Male',3,69000,'2019-06-25','Mumbai'),
(120,'Swathi','Female',4,51000,'2022-10-30','Delhi'),
(121,'Ajay','Male',5,55000,'2021-01-21','Pune'),
(122,'Deepika','Female',1,60000,'2020-07-13','Hyderabad'),
(123,'Harish','Male',2,47000,'2022-04-26','Bangalore'),
(124,'Lavanya','Female',3,68000,'2019-11-08','Mumbai'),
(125,'Pradeep','Male',4,50000,'2021-12-15','Delhi'),
(126,'Bhavana','Female',5,56000,'2022-08-04','Pune'),
(127,'Tarun','Male',1,65000,'2020-05-23','Chennai'),
(128,'Keerthi','Female',2,49000,'2023-01-29','Hyderabad'),
(129,'Ganesh','Male',3,70000,'2019-03-12','Mumbai'),
(130,'Nandini','Female',5,57000,'2022-09-16','Bangalore'),
(131,'Abhishek','Male',1,63000,'2021-02-14','Hyderabad'),
(132,'Shreya','Female',2,52000,'2022-06-18','Bangalore'),
(133,'Ankit','Male',3,71000,'2018-09-25','Mumbai'),
(134,'Riya','Female',4,53000,'2021-07-30','Delhi'),
(135,'Varun','Male',5,58000,'2022-01-12','Pune'),
(136,'Preeti','Female',1,62000,'2020-11-05','Chennai'),
(137,'Akash','Male',2,50000,'2023-02-15','Hyderabad'),
(138,'Sonal','Female',3,72000,'2019-04-22','Mumbai'),
(139,'Naveen','Male',4,54000,'2021-10-08','Delhi'),
(140,'Pallavi','Female',5,59000,'2022-03-27','Bangalore'),
(141,'Suraj','Male',1,66000,'2020-08-14','Chennai'),
(142,'Anu','Female',2,51000,'2021-05-19','Hyderabad'),
(143,'Mahesh','Male',3,73000,'2018-12-03','Mumbai'),
(144,'Tejaswini','Female',4,55000,'2022-04-11','Delhi'),
(145,'Kishore','Male',5,60000,'2021-09-01','Pune'),
(146,'Shruthi','Female',1,64000,'2020-06-21','Bangalore'),
(147,'Ravi','Male',2,52000,'2023-01-09','Hyderabad'),
(148,'Pavani','Female',3,74000,'2019-08-17','Mumbai'),
(149,'Venu','Male',4,56000,'2022-11-23','Delhi'),
(150,'Harika','Female',5,61000,'2021-03-06','Pune');
select*from Employees;

--1.TOTAL NUMBER OF EMPLOYEES.
SELECT COUNT(*)AS TotalEmployees
FROM Employees;
--Insight:-The company has a total of 50 employees.

--2.TOTAL NUMBER OF DEPARTMENTS.
SELECT COUNT(*)AS TotalDepartments
FROM Departments;
--Insight:-The organization consists of 5 departments.

--3.HIGHEST SALARY.
SELECT MAX(Salary)AS HighestSalary
FROM Employees;
--Insight:- The highest salary paid in the organization is 74,000.

--4.LOWEST SALARY.
SELECT MIN(salary)AS LowestSalary
FROM Employees;
--Insight:- The lowest salary paid in the organization is 45,000.

--5.AVERAGE SALARY.
SELECT AVG(salary)AS AverageSalary
FROM Employees;
--Insight:-The average employee salary provides an overview of compensation levels.

--6.DEPARTMENT-WISE EMPLOYEE COUNT.
SELECT d.DepartmentName,
count(e.EmployeeID)AS EmployeeCount
from Employees e
join Departments d on e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;
--Insight:-This analysis shows how employees are distributed across departments.

--7.AVERAGE SALARY BY DEPARTMENT.
SELECT d.DepartmentName,AVG(E.Salary)AS AverageSalary
FROM Employees e
join Departments d
ON e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;
--Insight:-Some departments offer higher average salaries than others.

--8.TOP 5 HIGHEST PAID EMPLOYEES.
SELECT TOP 5 EmployeeName,Salary
from Employees
ORDER BY Salary DESC;
--Insight:-Identifies the highest-paid employees in the organization.

--9.EMPLOYEES EARNING MAORE THAN 60,000.
SELECT EmployeeName,salary
FROM Employees
WHERE Salary>6000;
--Insight:-These employees belong to the higher salary bracket.

--10.EMPLOYEES HIRED AFTER 2022.
SELECT EmployeeName,HireDate
FROM Employees
WHERE HireDate>='2022-01-01';
--Insight:-Shows recently hired employees.

--11.EMPLOYEE COUNT BY CITY.
SELECT City,COUNT(*)AS EmployeeCount
from Employees
GROUP BY City;
--Insight:-Identifies cities with the highest employee concentraion.

--12.GENDER DISTRIBUTION.
SELECT Gender,COUNT(*)AS EmployeeCount
FROM Employees
GROUP BY Gender;
--Insight:-Shows Workforce gender distribution.

--13.SALARY CATEGORY USING CASE.
SELECT EmployeeName,Salary,
CASE
WHEN Salary>=65000 THEN 'High'
WHEN Salary>=55000 THEN 'Medium'
ELSE 'Low'
END AS SalaryCategory
FROM Employees;
--Insight:-Employees are categorized into salary bands for easier analysis.

--14.RANK EMPLOYEES BY SALARY(WINDOW FUNCTION).
SELECT EmployeeName,Salary,
RANK()OVER (ORDER BY Salary DESC)AS SalaryRank
FROM Employees;
--Insight:-Ranks employees based on salary levels.

--15.DEPARTMENT-WISE SALARY RANKING(CTE+WINDOW FUNCTION).
WITH SalaryRankCTE AS
(
SELECT EmployeeName,DepartmentID,Salary,
RANK()OVER(PARTITION BY DepartmentID ORDER BY Salary DESC)AS DeptRank from Employees)
SELECT*FROM SalaryRankCTE;
--Insight:-Identifies top earners within each department.

--16.DEPARTMENT-WISE TOTAL SALARY EXPENSE.
SELECT d.departmentName,SUM(e.Salary)AS TotalSalaryExpense
FROM Employees e
JOIN Departments d
ON e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;
--Insight:-Shows Which department has the highest salary expenditure.

--17.EMPLOYEES FROM HYDERABAD.
SELECT*FROM Employees
WHERE City='Hyderabad';
--Insight:-Identifies employees Working from hyderabad.

--18.EMPLOYEES IN IT DEPARTMENT.
SELECT e.EmployeeName,d.DepartmentName
FROM Employees e
join Departments d
ON e.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='IT';
--Insight:-Lists all employees belonging to the IT department.

--19.EMPLOYEES EARNING ABOVE AVERAGE SALARY.
SELECT EMployeeName,Salary
FROM Employees
WHERE Salary>(SELECT AVG(Salary)FROM Employees);
--Insight:-Identifies employees earning more than the company average.

--20.SECOND HIGHEST SALARY.
SELECT MAX(Salary)AS SecondHighestSalary
FROM Employees
WHERE Salary<(SELECT MAX(Salary) FROM Employees);
--Insight:-Find the Second-highest salary in the organization.

--21.DENSE RANK BY SALARY.
SELECT EmployeeName,Salary,
DENSE_RANK()OVER(ORDER BY Salary DESC)AS SalaryRank
FROM Employees;
--Insight:-Assigns salary ranks without skipping numbers.

--22.ROW NUMBER BY SALARY.
SELECT EmployeeName,Salary,
ROW_NUMBER()OVER(ORDER BY Salary DESC)AS RowNum
FROM Employees;
--Insight:-Gives a unique sequential ranking to each employee.

--23.HIGHEST PAID EMPLOYEE IN EACH DEPARTMENT.
WITH CTE AS(
SELECT EmployeeName,DepartmentID,Salary,
RANK()OVER(PARTITION BY DepartmentID ORDER BY Salary DESC)AS DeptRank
FROM Employees
)
SELECT*FROM CTE 
WHERE DeptRank=1;
--Insight:-Identifies the highest-paid employee in each department.

--24.DEPARTMENT-WISE EMPLOYEE RANKING.
SELECT EmployeeName,DepartmentID,Salary,
RANK()OVER(PARTITION BY DepartmentID ORDER BY Salary DESC)AS DeptRank
FROM Employees;
--Insight:-Ranks employees within their own departments.

--25.EMPLOYEES HIRED BEFORE 2021.
SELECT EmployeeName,HireDate
FROM Employees
WHERE HireDate<'2021-01-01';
--Insight:-Identifies experienced employees who joined before 2021.

--26.TOP3 HIGHEST PAID EMPLOYEES IN EACH DEPARTMENT.
WITH TopEmployees AS
(
SELECT e.EmployeeName,d.DepartmentName,e.Salary,
ROW_NUMBER()OVER(PARTITION BY e.DepartmentID ORDER BY e.Salary DESC)AS RowNum
FROM Employees e
join Departments d 
ON e.DepartmentID=d.DepartmentID
)
SELECT EmployeeName,DepartmentName,Salary FROM TopEmployees
WHERE RowNum<=3;
--Insight:-Identifies the top3 earners in each department.

--27.DEPARTMENT WITH HIGHEST AVERAGE SALARY.
SELECT TOP 1 d.DepartmentName,AVG(e.Salary)AS AvgSalary
FROM Employees e
JOIN Departments d ON e.departmentID=d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY AvgSalary DESC;
--Insight:-Show Which department offers the highest average salary.

--28.EMPLOYEES EARNING BETWEEN 55,000 AND 65,000.
SELECT EmployeeName,Salary FROM Employees
WHERE Salary BETWEEN 55000 AND 65000;
--Insight:- Identifies employees in the mid-Salary range.

--29.PERCENTAGE OF EMPLOYEES IN EACH DEPARTMENT.
SELECT d.DepartmentName,count(*)*100.0/
(SELECT COUNT(*)FROM Employees)AS EmployeePercentage
FROM Employees e
JOIN Departments d ON e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;
--Insight:-Show the Workforce distribution across departments as percentages.

--30.EMPLOYEES WHOSE SALARY IS HIGHER THAN THEIR DEPARTMENT AVERAGE.
SELECT e.EmployeeName,e.Salary,d.DepartmentName
FROM Employees e
JOIN Departments d ON e.DepartmentID=d.DepartmentID
WHERE e.Salary>
(
SELECT AVG(Salary) FROM Employees
WHERE DepartmentID=e.DepartmentID
);
--Insight:-Identifies high-Performing employees whose salary is above their department average.
