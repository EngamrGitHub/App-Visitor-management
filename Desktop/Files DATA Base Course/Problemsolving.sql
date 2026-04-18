SELECT SUM(POPULATION)
FROM CITY
WHERE COUNTRYCODE = 'JPN';

SELECT  MaX(POPULATION) between MIN(POPULATION) From CITY

------------------
3??????/
------------------
use Company_SD

Select e.Fname+''+e.Lname , e.Salary AS 'EmployeeName' From Employee e
where e.Salary > (Select AVG(e.Salary) From Employee e)

Select * From Employee 
Select * From Works_for

INSERT INTO Project VALUES ('AL Solimaniah',800,'Cairo_Alex Road','Alex',10,700),
('Al Rabwah',900,'6th of October City','Giza',10,120),
 ('Al Rawdah',1000,'Zaied City','Giza',10,300),
('Al Rowad',1100,'Cairo_Faiyom Road','Giza',20,250),
 ('Al Rehab',1200,'Nasr City','Cairo',30,400),
('Pitcho american',1300,'Maady','Cairo',30,500),
('Ebad El Rahman',1400,'Ring Road','Cairo',20,600);

SELECT * FROM Project

select * from Departments
Select d.Dname , COUNT(e.SSN) From Departments d
join Employee e on d.Dnum=e.Dno
Group By d.Dname
Having count(e.SSN) > 2

Select e.Fname  From Employee e
left Join Works_for W on w.ESSn = e.SSN
where w.ESSn is null 

alter table Project
Add  Budget int ;

Select p.Pname , p.Budget From Project p
where p.Budget > (Select AVG(P.Budget) From Project p);

Select * from Dependent 
Select * From Employee
Select * From Employee e
where e.SSN =(Select MAX(d.ESSN) From Dependent d where e.SSN = d.ESSN)

seLECT e.Fname fROM Employee e
join Dependent d on d.ESSN=e.SSN
GrouP By e.Fname 

Create Table Client(
Id int ,
CName varchar(50),
)
insert into Client values
(4,'Amr'),
(1,'Ahmed'),
(2,'Omar'),
(3,'Ali');

Create Clustered index idx_Client_Id
on Client(Id)

Select *  From Client

Create NonClustered Index index_Work_ESS
on Works_for(ESSn,Pno)

Select * From Works_for w
Where w.ESSn = 223344 And w.Pno=100

ALTER TABLE Works_for
DROP CONSTRAINT FK_Works_for_Project;

alter table Project 
Drop CONSTRAINT PK_project 

Create Unique Index Index_depart_DNAME
on Departments(DName)

Select d.Dname From Departments d

Create NonClustered Index index_Emp_Dno
on Employee(DNO)

Select e.Dno From Employee e




