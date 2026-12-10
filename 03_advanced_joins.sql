/* ==============================================================================
   2. ADVANCED JOINS
============================================================================== */

USE MyDatabase;

SELECT *
FROM customers;
SELECT * 
FROM orders

-- LEFT ANTI JOIN
/* Get all customers who haven't placed any order */
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL

-- RIGHT ANTI JOIN: return rows from right that has no match in left
/* Get all orders without matching customers*/
SELECT *
FROM customers as c
right join orders as o
on c.id = o.customer_id
where c.id is null 

-- Alternative to RIGHT ANTI JOIN using LEFT JOIN
/* Get all orders without matching customers */
SELECT * 
FROM orders as o
left join customers as c
on c.id = o.customer_id
where c.id is null 

-- Alternative to INNER JOIN using LEFT JOIN
/* Get all customers along with their orders,
   but only for customers who have placed an order */
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL

-- FULL ANTI JOIN: Return only rows that do not match in either tables
/* Find customers without orders and orders without customers */
SELECT *
from customers as c
full join orders as o
ON c.id = o.customer_id
where o.customer_id is null or c.id is null

-- CROSS JOIN
/* Generate all possible combinations of customers and orders */
SELECT *
FROM customers
CROSS JOIN orders

-- SQL TASK: 
/* Get all the customers along with their orders, 
   but only for customers who have placed an order
   BUT WITHOUT USING INNER JOIN*/
SELECT *
FROM customers;
SELECT * 
FROM orders

SELECT *
from customers as c
full join orders as o
ON c.id = o.customer_id
where o.customer_id is not null

