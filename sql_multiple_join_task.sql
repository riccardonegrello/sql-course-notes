/* ==============================================================================
   3. MULTIPLE TABLE JOINS (4 TABLES)
============================================================================== */

/* TASK: Using SalesDB, Retrieve a list of all orders, along with the related customer, product,
   and employee details. For each order, display:
   - Order ID
   - Customer's name
   - Product name
   - Sales 
   - Product price
   - Salesperson's name */

USE SalesDB

--SELECT *
--FROM Sales.Customers;
--SELECT *
--FROM Sales.Employees;
--SELECT *
--FROM Sales.Orders;
--SELECT *
--FROM Sales.OrdersArchive;
--SELECT *
--FROM Sales.Products

SELECT 
	o.OrderID,
	o.Sales,
	c.FirstName as c_firstname,
	c.LastName as c_lastname,
	p.Product,
	p.Price,
	e.FirstName as e_firstname, 
	e.LastName as e_lastname

FROM Sales.Orders as o
LEFT JOIN Sales.Customers as c
ON o.CustomerID = c.CustomerID 
LEFT JOIN Sales.Products as p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees as e
ON o.SalesPersonID = e.EmployeeID