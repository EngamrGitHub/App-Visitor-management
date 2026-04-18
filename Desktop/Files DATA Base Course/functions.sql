using Funcation
-- Customers
CREATE TABLE Customers (
    CustomerID NVARCHAR(50) PRIMARY KEY,
    CustomerName NVARCHAR(100)
);


-- Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID NVARCHAR(50),
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Order Details
CREATE TABLE [Order Details] (
    OrderID INT,
    ProductID INT,
    UnitPrice MONEY,
    Quantity INT,
    Discount REAL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Customers
INSERT INTO Customers VALUES 
('ALFKI', 'Alfreds Futterkiste'),
('ANATR', 'Ana Trujillo');
Insert into Customers VALUES 
('ss','Omar'),
('ssl','Ali');

-- Orders
INSERT INTO Orders VALUES 
(10250, 'ALFKI', '2024-01-01'),
(10251, 'ANATR', '2024-02-01');

-- Order Details
INSERT INTO [Order Details] VALUES 
(10250, 1, 100, 2, 0.1),
(10250, 2, 50, 1, 0.05),
(10250, 3, 200, 3, 0.2),

(10251, 1, 150, 1, 0),
(10251, 2, 80, 2, 0.1);

-- 1 SCALER FUNCTIONS (single value)
Select
OD.Quantity,
OD.UnitPrice,
OD.Discount,
dbo.CalculatePrice(OD.Quantity, OD.UnitPrice, OD.Discount) AS SUBTOTAL
From dbo.[Order Details] OD where OrderId = 10250;





GO

CREATE OR ALTER FUNCTION dbo.CalculatePrice
(
    @quantity INT, 
    @Price MONEY,
    @discount REAL
)
RETURNS MONEY
WITH SCHEMABINDING
AS
BEGIN
    DECLARE @SubTotal MONEY;

    SELECT @SubTotal = CONVERT(MONEY, 
        (1 - @discount) * (@quantity * @Price), 2);

    RETURN @SubTotal;
END;

--Table-Valued Function (TVF)
GO
Create or Alter Function dbo.CalculatePricedes(@orderid int)
RETURNs Table
As
Return(
Select
OD.Quantity,
OD.UnitPrice,
OD.Discount,
dbo.CalculatePrice(OD.Quantity, OD.UnitPrice, OD.Discount) AS SUBTOTAL
From dbo.[Order Details] OD where OrderId = @orderid
);

Select * from dbo.CalculatePricedes(10250)
INSERT INTO Customers (CustomerID, CustomerName)
VALUES 
('C001', 'Ahmed'),
('C002', 'Mohamed'),
('C003', 'Ali'),
('C004', 'Omar'),
('C005', 'Youssef'),
('C006', 'Mahmoud'),
('C007', 'Hassan'),
('C008', 'Ibrahim');

Select  
c.CustomerName,
Row_Number() OVER(ORDER BY CustomerName DESC) AS ROWNUMBER
From Customers c


SELECT *
FROM
(
Select c.CustomerName,Row_Number() Over(ORDER BY c.CustomerName) As RowNumber From Customers c
)t
where RowNumber Between 1 And 10


Select
*
From (
Select c.CustomerName, Row_Number() OVER(ORDER BY c.CustomerName) As RowNumber From Customers c
)t
where RowNumber <= 3;


Select 
t.CustomerID,
t.CustomerName 
From(
select
c.CustomerID,
c.CustomerName,
Row_Number() OVER(partition by CustomerName order by CustomerID) As RowNumber From Customers c)t 


--WHERE RowNumber > 1

Select t.CustomerID , t.CustomerName From (
Select c.CustomerID , c.CustomerName ,
ROW_NUMBER() OVER(Partition By c.CustomerName  Order by c.CustomerID) As RowNumber
From Customers c)t

CREATE TABLE Employe (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50),
    Salary INT
);

INSERT INTO Employe  VALUES
('Ahmed', 10000),
('Omar', 15000),
('Ali', 10000),
('Mona', 20000),
('Sara', 15000),
('Hassan', 12000);


Select 
e.Name,
e.Salary,
DENSE_RANK() OVER(Order By e.Salary) As RankNum
From Employe e


Select
e.Name,
e.Salary,
RANK() OVER(ORDER BY e.Salary) As Rank_number
From Employe e



Select
e.Name,
e.Salary,
NTILE(3) OVER(ORDER BY e.Salary) As Rank_number
From Employe e

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    Name NVARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    CategoryID INT,
    Name NVARCHAR(50),
    FOREIGN KEY (CategoryID)
    REFERENCES Categories(CategoryID)
    ON DELETE CASCADE
);

INSERT INTO Categories VALUES
(1, 'Phones'),
(2, 'Laptops');

INSERT INTO Products VALUES
(1, 1, 'iPhone'),
(2, 1, 'Samsung'),
(3, 2, 'Dell');

Select * From Categories 
Select * From Products 

Delete From Categories  where CategoryID = 1