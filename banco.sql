CREATE DATABASE Fumaco;
GO
USE Fumaco;
GO
CREATE SCHEMA Sales;
GO
CREATE TABLE Sales.Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(40) NOT NULL
);
CREATE TABLE Sales.Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES Sales.Customer(CustomerID),
    OrderDate DATETIME NOT NULL,
    FilledDate DATETIME NULL,
    Status CHAR(1) NOT NULL CHECK (Status IN ('O', 'F', 'X')), -- aberto, preenchido, cancelado
    Amount INT NOT NULL
);
GO
CREATE PROCEDURE Sales.uspNewCustomer @CustomerName NVARCHAR(40), @CustomerID INT OUTPUT AS
BEGIN
    INSERT INTO Sales.Customer (CustomerName) VALUES (@CustomerName);
    SET @CustomerID = SCOPE_IDENTITY();
END
GO
CREATE PROCEDURE Sales.uspPlaceNewOrder @CustomerID INT, @Amount INT, @OrderDate DATETIME, @Status CHAR(1) AS
BEGIN
    INSERT INTO Sales.Orders (CustomerID, OrderDate, Status, Amount) VALUES (@CustomerID, @OrderDate, @Status, @Amount);
    RETURN SCOPE_IDENTITY();
END
GO
CREATE PROCEDURE Sales.uspFillOrder @orderID INT, @FilledDate DATETIME AS
    UPDATE Sales.Orders SET Status = 'F', FilledDate = @FilledDate WHERE OrderID = @orderID AND Status = 'O';
GO
CREATE PROCEDURE Sales.uspCancelOrder @orderID INT AS
    UPDATE Sales.Orders SET Status = 'X' WHERE OrderID = @orderID AND Status = 'O';
GO