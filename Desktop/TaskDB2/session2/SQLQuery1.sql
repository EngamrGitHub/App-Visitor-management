use Company_SD
Select * from Departments
Select * from Employee

Select * from Works_for
Select * from Project
Select d.Dnum,d.Dname,d.MGRSSN,e.Fname + ' '+e.Lname As 'MangerName' From Departments d
Join Employee e  on d.MGRSSN = e.SSN



Select e.Fname + '  ' + e.Lname As 'EmployeeName' From Employee e
join Departments d on e.Dno = d.Dnum
join Works_for w on e.SSN = w.ESSn
join Project p on w.Pno = p.Pnumber
where e.Dno =10 And w.Hours >=10 And p.Pname= 'Al Rabwah'

Select e.Fname +''+e.Lname As 'EmpNameSupKamel' From Employee e
join Employee s on e.Superssn = s.SSN
where  s.Fname='Kamel'And s.Lname='Mohamed'

Select e.Fname+''+e.Lname As 'EmployeeName' , p.Pname  From  Employee e
join Works_for w on e.SSN = w.ESSn
join Project p on p.Pnumber = w.Pno
order by p.Pname

Select p.Pnumber , p.Pname , s.Lname , s.Bdate   From Employee e
Join Employee s on s.SSN = e.Superssn
join Departments d on d.MGRSSN = s.SSN
join Works_for w on s.SSN = w.ESSn
join Project p on w.Pno = p.Pnumber

Select * from Employee
select * from Departments

SELECT *
FROM Employee
CROSS JOIN Departments;

Select * from Dependent


Select e.Fname+''+e.Lname As 'Employee' , D.* From Employee e
LEFT Join Dependent D on e.SSN=D.ESSN
--------------------------------------------------------------------
Select e.Fname ,'EmployeeName' AS type From Employee e
union
Select d.Dname , 'DepartmentName' As type  From Departments d

Select p.Pname , e.Fname , w.Hours  From Project p
Join Works_for w on w.Pno = p.Pnumber
Join Employee e on e.SSN = w.ESSn
where w.Hours>50 OR e.Fname = 'Ahmed'


Select * FRom Employee
Select * From Departments

Select e.Fname+''+e.Lname , d.Dname From Employee e
Join Departments d on d.Dnum = e.Dno

Select e.Fname , e.Lname From Employee e
union 
Select d.Dname FRom Departments d

Select * FRom Employee

