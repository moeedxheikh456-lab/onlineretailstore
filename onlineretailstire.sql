CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderTotal REAL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, Name, City) VALUES (1, 'Ali Khan', 'Karachi');
INSERT INTO Customers (CustomerID, Name, City) VALUES (2, 'Sara Ahmed', 'Lahore');
INSERT INTO Customers (CustomerID, Name, City) VALUES (3, 'Bilal Raza', 'Karachi');

INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES (1, 1, 50000);
INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES (2, 1, 30000);
INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES (3, 2, 15000);
INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES (4, 3, 120000);
INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES (5, 3, 5000);

SELECT 
    c.Name AS CustomerName,
    SUM(o.OrderTotal) AS TotalSpend,
    CASE
        WHEN SUM(o.OrderTotal) > 100000 THEN 'VIP'
        ELSE 'Regular'
    END AS CustomerType
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE c.City = 'Karachi'
GROUP BY c.CustomerID, c.Name
HAVING SUM(o.OrderTotal) > 20000
ORDER BY TotalSpend DESC;
