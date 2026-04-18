use TaskDB
Create table Student(
Id int identity(1,1) Primary Key,
Name varchar(50) not null,
Emailaddress varchar(50) not null,
major varchar(50) not null,
YearD datetime not null,
GPA DECIMAL(3,2) NOT NULL,
);

Alter Table Student
Drop Column Age 
Alter Table student
Alter column Age int not null
Select s.Name , s.GPA from Student s
where s.GPA >2.5

INSERT INTO Student (Name, Emailaddress, major, YearD, GPA)
VALUES
('Ahmed Ali', 'ahmed@uni.com', 'CS', '2024-10-01', 3.20),
('Mona Hassan', 'mona@uni.com', 'Business', '2023-10-01', 3.70),
('Khaled Samy', 'khaled@uni.com', 'Mechanical', '2022-10-01', 2.95),
('Sara Adel', 'sara@uni.com', 'Architecture', '2024-10-01', 3.10),
('Omar Nabil', 'omar@uni.com', 'CS', '2021-10-01', 3.85);

Update dbo.Student
set GPA = 3.00
where GPA < 3.00;

select * from Student
delete Student 
where Id > 10;

select * from Student s
where s.Name like '%[a]%' 

select s.Name from Student s
order by s.Name Asc
select s.Name from Student s
order by s.Name desc

select s.Name , s.GPA  from student s
where GPA > 3;

DELETE FROM Student 
where Age IS NULL;

Create table Courses(
Id int identity(1,1) Primary Key,
Names varchar(50) not null,
prerequisites varchar(50) not null,
descriptions varchar(50) not null,
codes varchar(50),
schedules DATETIME not null,
dep_id int ,
);



INSERT INTO Courses (Names,prerequisites,descriptions,codes,schedules,dep_id)
VALUES
('Database 1', 'None', 'Introduction to SQL', 'CS201', '2026-03-01 09:00:00', 1),
('Data Structures', 'CS201', 'Arrays and Linked Lists', 'CS202', '2026-03-02 11:00:00', 1),
('Thermodynamics', 'Physics', 'Heat and Energy Systems', 'ME201', '2026-03-03 10:00:00', 2),
('Marketing Basics', 'None', 'Principles of Marketing', 'BU101', '2026-03-04 12:00:00', 1),
('Architectural Design 1', 'None', 'Basic Design Concepts', 'AR101', '2026-03-05 13:00:00', 1);
INSERT INTO Courses (Names,prerequisites,descriptions,codes,schedules,dep_id)
values
('cs', 'None', 'computerscience', 'CS201', '2026-03-01 09:00:00', 1),
('Net', 'fgh', 'network', 'net514', '2026-03-01 09:00:00', 2);
Alter Table Courses
ADD Price int DEFAULT 1000;

Select * from Courses 
delete from Courses
where Price Is Null

Alter Table Courses
ADD Constraint FK_Courses_Dep foreign Key (dep_id)
references Departments(Id)

SELECT Id, Names, codes
FROM Courses
ORDER BY Id;

Create Table Departments(
Id int identity(1,1) primary key,
Names varchar(50) not null,
Locations varchar(50) not null
);

INSERT INTO Departments
VALUES
('Computer Science', 'Cairo'),
('Mechanical', 'Giza'),
('Business', 'Maadi'),
('Architecture', 'Nasr City');

Create Table Professors(
Id int identity(1,1) primary key,
Names varchar(50) not null,
EmailAddresses varchar(50) not null,
AcademicRanks  varchar(50) not null,
);
INSERT INTO Professors
VALUES
('Dr. Ahmed Hassan', 'ahmed.hassan@uni.com', 'Professor'),
('Dr. Mona Ali', 'mona.ali@uni.com', 'Associate Professor'),
('Dr. Karim Adel', 'karim.adel@uni.com', 'Assistant Professor'),
('Dr. Salma Nabil', 'salma.nabil@uni.com', 'Lecturer'),
('Dr. Omar Tarek', 'omar.tarek@uni.com', 'Professor');
Create Table Eventss(
Id int identity(1,1) primary key,
Names varchar(50) not null,
EDate Date not null,
ETime DateTime not null,
Locations varchar(50) not null
);
INSERT INTO Eventss 
VALUES
('Open Day', '2026-03-10', '2026-03-10 10:00:00', 'Cairo Campus'),

('Career Fair', '2026-04-15', '2026-04-15 11:30:00', 'Giza Campus'),

('AI Conference', '2026-05-20', '2026-05-20 09:00:00', 'Nasr City'),

('Engineering Expo', '2026-06-05', '2026-06-05 12:00:00', 'Maadi Hall'),

('Graduation Ceremony', '2026-07-25', '2026-07-25 18:00:00', 'Main Auditorium');
Create Table Entrollment(
Id int Identity(1,1) primary key,
Stud_Id int ,
Course_Id int,
Grade varchar(50),
ENTDate Date 
);
INSERT INTO Entrollment (Stud_Id, Course_Id, Grade, ENTDate)
VALUES
(1, 3, 'A',  '2026-02-20'),
(1, 4, 'B+', '2026-02-22'),
(2, 3, 'B',  '2026-02-25');
Alter Table Entrollment
ADD Constraint FK_Entrollment_Stud_id 
foreign key (Stud_Id) references Student(Id)
ALTER TABLE Entrollment DROP FK_Entrollment_Course_id ;
Alter Table Entrollment
ADD Constraint FK_Entrollment_Course_id 
foreign key (Course_Id) references Courses(Id)

Create Table ResearchProject(
Id int identity(1,1) primary key,
Title varchar(150) not null,
Budget DECIMAL(18,2) not null,
ResDescription varchar(500) not null,
Timeline DateTime not null,
);

Create Table Scholarships(
Id int Identity(1,1) primary key,
ApplicationProcess VARCHAR(500) not null,
Amount int not null,
Major varchar(50) not null,
Names varchar(50) not null,
GPA DECIMAL(3,2)
);

Create Table Facilities(
Id int identity(1,1) primary key,
Names varchar(50) not null,
FacType varchar(50) not null,
Capacity int not null,
Locations varchar(50) not null
);

Create Table Administrative(
Id int identity(1,1) primary key,
Names varchar(50) not null,
Positions varchar(50) not null,
ContactInformation VARCHAR(500) not null,
AcademicRank VARCHAR(100) not null,
dep_id int ,
);
Alter table Administrative
ADD CONSTRAINT FK_Administrative_Dep
FOREIGN KEY (dep_id)
REFERENCES Departments(Id);

Create Table EVE_deprt(
Id int identity(1,1) primary key,
Event_Id int ,
Dep_Id int ,
);

Alter table EVE_deprt
ADD CONSTRAINT EVE_deprt_Event  
FOREIGN KEY(Event_Id)
REFERENCES Eventss(Id);

ALTER TABLE EVE_deprt DROP CONSTRAINT EVE_deprt_Dep;

ALTER TABLE EVE_deprt
ADD CONSTRAINT EVE_deprt_Dep
FOREIGN KEY (Dep_Id) REFERENCES Departments(Id);

Create Table Pro_department(
Id int identity(1,1) primary key,
Dep_Id int,
Prof_id int
);
Alter table Pro_department
ADD CONSTRAINT Pro_department_Dep  
FOREIGN KEY(Dep_Id)
REFERENCES Departments(Id);

Alter table Pro_department
ADD CONSTRAINT Pro_department_Prof  
FOREIGN KEY(Prof_id)
REFERENCES Professors(Id);

Create Table Stud_Faclities(
Id int identity(1,1) primary key,
Stud_Id int ,
Facl_Id int 
);

Alter Table Stud_Faclities 
ADD CONSTRAINT FK_Stud_Faclities_stud FOREIGN KEY
(Stud_Id) references Student(Id)

Alter TABLE Stud_Faclities
ADD CONSTRAINT FK_Stud_Faclities_Facl FOREIGN KEY
(Facl_Id) REFERENCES Facilities(Id)

Create Table Stud_Scholarships(
Id int identity(1,1) primary key,
Student_id int ,
Scholarship_Id int
);

Alter Table Stud_Scholarships
ADD CONSTRAINT FK_Stud_Scholarships
FOREIGN KEY (Student_id) REFERENCES Student(Id)

Alter Table Stud_Scholarships
ADD CONSTRAINT FK_Stud_Schol
FOREIGN KEY (Scholarship_Id) REFERENCES Scholarships(Id)

Create Table Prof_Research(
Id int Identity(1,1) primary key,
Prof_Id int,
Research_Id int 
);

Alter Table Prof_Research
ADD CONSTRAINT FK_Prof_Research_prof
FOREIGN KEY (Prof_Id) REFERENCES Professors(Id)

Alter Table Prof_Research
ADD CONSTRAINT FK_Prof_Research_Research
FOREIGN KEY (Research_Id) REFERENCES ResearchProject(Id)

Create Table Student_Researcht(
Id int identity(1,1) primary key,
Stud_Id int,
Research_id int
);

Alter Table Student_Researcht
ADD CONSTRAINT FK_Student_Researcht_Stud_Id
FOREIGN KEY (Stud_Id) REFERENCES Student(Id)

Alter Table Student_Researcht
ADD CONSTRAINT FK_Student_Researcht_Research_id
FOREIGN KEY (Research_id) REFERENCES ResearchProject(Id)

Create Table Prof_Course(
Id int identity(1,1) primary key,
Student_Id int ,
Course_Id int
);

Alter Table Prof_Course 
Add constraint FK_Prof_Course_Student Foreign Key (Student_Id) references Professors(Id)
ALTER TABLE Prof_Course DROP CONSTRAINT FK_Prof_Course_Student;

Alter Table Prof_Course 
ADD Constraint FK_Prof_Course_Course Foreign Key (Course_Id) references Courses(Id)

Create Table Stud_Course(
Id int identity(1,1) primary key,
Student_Id int,
Course_id int,
Grade varchar(50),
Data DateTime not null
);

Alter Table Stud_Course
ADD CONSTRAINT FK_Stud_Course_Student FOREIGN KEY (Student_Id) REFERENCES Student(Id)
ALTER TABLE Stud_Course DROP CONSTRAINT FK_Stud_Course_Course;
Alter Table Stud_Course
ADD CONSTRAINT FK_Stud_Course_Course FOREIGN KEY (Course_id) REFERENCES Courses(Id)