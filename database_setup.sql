-- 1. Create New DataBase
CREATE DATABASE RetailSQLProject;
GO

USE RetailSQLProject;
GO

-- 2. Create Customers Table 
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50),
    Segment VARCHAR(30)
);

-- 3. Create Orders Table 
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,
    Category VARCHAR(30),
    Product VARCHAR(50),
    Sales DECIMAL(10, 2),
    Profit DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 4. Data Insert  (Customers)
INSERT INTO Customers VALUES
(1, 'Aarav Sharma', 'Delhi', 'Corporate'),
(2, 'Priya Verma', 'Mumbai', 'Consumer'),
(3, 'Rohan Gupta', 'Bengaluru', 'Home Office'),
(4, 'Sneha Patel', 'Pune', 'Corporate'),
(5, 'Vikram Singh', 'Jaipur', 'Consumer'),
(6, 'Neha Nair', 'Kochi', 'Home Office');

-- 5. Data Insert  (Orders)
INSERT INTO Orders VALUES
(101, '2026-01-05', 1, 'Technology', 'Laptop', 55000, 8250),
(102, '2026-01-12', 2, 'Furniture', 'Office Chair', 12000, 2400),
(103, '2026-01-18', 3, 'Technology', 'Monitor', 14000, 2800),
(104, '2026-02-03', 1, 'Office Supplies', 'Printer Ink', 3500, 700),
(105, '2026-02-10', 4, 'Technology', 'Smartphone', 28000, 4200),
(106, '2026-02-14', 2, 'Technology', 'Tablet', 22000, 3300),
(107, '2026-02-22', 5, 'Furniture', 'Study Desk', 18000, 2700),
(108, '2026-03-04', 1, 'Furniture', 'Bookshelf', 8500, 1275),
(109, '2026-03-11', 6, 'Office Supplies', 'Binders', 1500, 300),
(110, '2026-03-19', 4, 'Technology', 'Laptop', 55000, 8250),
(111, '2026-03-25', 3, 'Furniture', 'Office Chair', 12000, 2400),
(112, '2026-03-29', 5, 'Technology', 'Smartphone', 28000, 4200);