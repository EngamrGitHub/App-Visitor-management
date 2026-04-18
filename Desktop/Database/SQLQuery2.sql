CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY IDENTITY,
    CustomerName NVARCHAR(150) NOT NULL,
    Phone NVARCHAR(20),
    Address NVARCHAR(250)
);

CREATE TABLE Items
(
    ItemId INT PRIMARY KEY IDENTITY,
    ItemName NVARCHAR(150) NOT NULL,
    Price DECIMAL(18,2) NOT NULL
);

CREATE TABLE Invoices
(
    InvoiceId INT PRIMARY KEY IDENTITY,
    InvoiceNumber INT UNIQUE,
    InvoiceDate DATETIME DEFAULT GETDATE(),
    CustomerId INT NOT NULL,
    Total DECIMAL(18,2),

    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

CREATE TABLE InvoiceDetails
(
    Id INT PRIMARY KEY IDENTITY,
    InvoiceId INT NOT NULL,
    ItemId INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    LineTotal DECIMAL(18,2),

    FOREIGN KEY (InvoiceId) REFERENCES Invoices(InvoiceId),
    FOREIGN KEY (ItemId) REFERENCES Items(ItemId)
);

INSERT INTO Customers (CustomerName, Phone, Address)
VALUES 
('Ahmed Ali','010012000','Cairo'),
('Mohamed Hassan','011211111','Giza'),
('Company ABC','012522222','Nasr City');

INSERT INTO Items (ItemName, Price)
VALUES
('Keyboard',250),
('Mouse',150),
('Monitor',3200),
('Flash 32GB',180),
('Laptop Dell',25000);

INSERT INTO Customers (CustomerName) VALUES ('Cash Customer')
INSERT INTO Customers (CustomerName) VALUES ('Ahmed Ali')

INSERT INTO Items (ItemName, Price) VALUES ('Keyboard', 500)
INSERT INTO Items (ItemName, Price) VALUES ('Mouse', 250)
INSERT INTO Items (ItemName, Price) VALUES ('Monitor', 3500)


