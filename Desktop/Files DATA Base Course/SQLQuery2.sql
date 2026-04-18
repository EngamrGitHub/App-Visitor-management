use Company_SD
Select e.Fname , e.Salary  From Employee e
where e.Salary >(Select AVG(e.Salary) from Employee e);
Select * From Employee
Select * FRom Departments
select d.Dname from Departments d 
Where (Select Count(*) From Employee e  where e.Dno = d.Dnum ) >2
