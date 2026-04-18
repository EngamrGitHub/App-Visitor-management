USE Company_SD
SELECT d.Dname , d.Dnum FROM Departments d
where d.Dnum between 10 and 30

Select * from Departments


SELECT d.Dname, SUM(e.Salary) AS TotalSalary
FROM Departments d
JOIN Employee e ON d.Dnum = e.Dno
GROUP BY d.Dname;

SELECT P.Pname , SUM(P.Pnumber) AS 'ProductNumber' FROM Project P
GROUP BY P.Pname

Select d.Dname , AVG(e.Salary) AS 'emp Salary'  from Employee e
Join Departments d on d.Dnum = e.Dno 
Group By d.Dname;

Select e.Fname , e.Dno from Employee e
Select e.Fname , ISNULL (e.Dno,0) As 'DepartmentNumber' From Employee e
