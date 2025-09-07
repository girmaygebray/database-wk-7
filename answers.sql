-- Q1. Create ProductDetail table

CREATE TABLE ProductDetail (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Products VARCHAR(255) NOT NULL
);

-- Insert sample records
INSERT INTO ProductDetail (OrderID, CustomerName, Products)
VALUES
(101, 'John Doe', 'Laptop, Mouse'),
(102, 'Jane Smith', 'Tablet, Keyboard, Mouse'),
(103, 'Emily Clark', 'Phone');

-- Transform ProductDetail into 1NF
SELECT OrderID, CustomerName, TRIM(SUBSTRING_INDEX(Products, ',', 1)) AS Product
FROM ProductDetail WHERE OrderID = 101
UNION ALL
SELECT OrderID, CustomerName, TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(Products, ',', 2), ',', -1))
FROM ProductDetail WHERE OrderID = 101
UNION ALL
SELECT OrderID, CustomerName, TRIM(SUBSTRING_INDEX(Products, ',', -1))
FROM ProductDetail WHERE OrderID = 102
UNION ALL
SELECT OrderID, CustomerName, Products
FROM ProductDetail WHERE OrderID = 103;

-- Q2. A SQL query to transform OrderDetails table into 2NF
-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

-- Create OrderItems table
CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert data into Orders
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Insert data into OrderItems
INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
