
-- Workbook 7a - Exercise 2: Basic Queries
-- Northwind Database

USE northwind;

-- Question 1
-- What is the name of the table that holds the items Northwind sells?
-- Answer: Products

-- Question 2
-- List the product id, product name, and unit price of every product.
SELECT ProductID, ProductName, UnitPrice
FROM Products;

-- Question 3
-- List every product, sorted in ascending order by price.
SELECT ProductID, ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice ASC;

-- Question 4
-- Products with a unit price of $7.50 or less.
SELECT *
FROM Products
WHERE UnitPrice <= 7.50;

-- Question 5
-- Products with at least 100 units on hand, highest price first.
SELECT *
FROM Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- Question 6
-- Same products, sorted by price descending,
-- then by product name ascending.
SELECT *
FROM Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName ASC;

-- Question 7
-- Products with no units on hand but at least one on backorder.
SELECT *
FROM Products
WHERE UnitsInStock = 0
AND UnitsOnOrder > 0
ORDER BY ProductName ASC;

-- Question 8
-- What is the name of the table holding product categories?
-- Answer: Categories

-- Question 9
-- List all columns and rows in Categories.
SELECT *
FROM Categories;

-- Seafood category ID:
-- Answer: 8

-- Question 10
-- How does Products identify each item's category?
-- Answer: CategoryID
-- List all seafood products.
SELECT ProductID, ProductName, SupplierID, CategoryID,
       QuantityPerUnit, UnitPrice, UnitsInStock,
       UnitsOnOrder, ReorderLevel, Discontinued
FROM Products
WHERE CategoryID = 8;


-- Question 11
-- First and last names of all employees.
SELECT FirstName, LastName
FROM Employees;

-- Question 12
-- Employees with "manager" in their titles.
SELECT *
FROM Employees
WHERE Title LIKE '%manager%';

-- Question 13
-- List distinct employee job titles.
SELECT DISTINCT Title
FROM Employees;

-- Question 14
-- Employees with a salary between $2000 and $2500.
SELECT *
FROM Employees
WHERE Salary BETWEEN 2000 AND 2500;

-- Question 15
-- List all information about all suppliers.
SELECT *
FROM Suppliers;

-- Question 16
-- How does Products identify each product's supplier?
-- Answer: SupplierID

-- First, find the SupplierID for Tokyo Traders.
SELECT SupplierID, CompanyName
FROM Suppliers
WHERE CompanyName = 'Tokyo Traders';

-- Then use the SupplierID returned above
-- in the following Products query.
-- Replace the value below with that SupplierID.
SELECT Products.*
FROM Products
WHERE SupplierID = 1;
