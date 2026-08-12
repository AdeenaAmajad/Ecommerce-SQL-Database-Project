USE ecommerce;

SELECT customer_id, customer_name, customer_email
FROM Customers
WHERE customer_id = 7 AND customer_name = 'Zain Malik';
SELECT customer_id, customer_name, customer_email
FROM Customers
WHERE customer_id = 7
OR customer_id = 8;
SELECT customer_id, customer_name
FROM Customers
WHERE customer_id IN (2, 5, 9);
SELECT customer_id, customer_name FROM Customers
WHERE customer_name LIKE 'A%';
select customer_id ,customer_name FROM Customers
where customer_name like '%Ali%';
select customer_id, customer_name From Customers
order by customer_id  DESC
limit 5;
select COUNT(*) as total_customers from Customers;
SELECT customer_id, 
       SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;
SELECT AVG(total_amount) AS average_order_amount FROM Orders;
SELECT 
    MIN(total_amount) AS minimum_order,
    MAX(total_amount) AS maximum_order
FROM Orders;
SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id;
SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1; 
SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id;
SELECT Customers.customer_name,
       Orders.order_id
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id;
SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount,
       Payments.payment_method
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id
INNER JOIN Payments
    ON Orders.order_id = Payments.order_id;
UPDATE Customers
SET customer_name = 'Zain Malik Updated'
WHERE customer_id = 7;
SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
RIGHT JOIN Orders
    ON Customers.customer_id = Orders.customer_id;
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
);
SELECT product_name
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);
SELECT product_name
FROM Products
WHERE price = (
    SELECT MAX(price)
    FROM Products
);
SELECT order_id, total_amount
FROM Orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM Orders
);
-- Har customer ne total kitna amount spend kiya hai?
SELECT Customers.customer_name,
       COUNT(Orders.order_id) AS total_orders
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.customer_name;
SELECT Customers.customer_name,
       SUM(Orders.total_amount) AS total_spent
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.customer_name;
-- Har product ka naam aur uski current stock quantity show karo.
SELECT Products.product_name,
       Inventory.stock_quantity
FROM Products
INNER JOIN Inventory
    ON Products.product_id = Inventory.product_id;
-- Show each order along with the customer's name and the payment method used.
SELECT Orders.order_id,
       Customers.customer_name,
       Payments.payment_method
FROM Orders
INNER JOIN Customers
    ON Orders.customer_id = Customers.customer_id
INNER JOIN Payments
    ON Orders.order_id = Payments.order_id;
-- Find the customer(s) who placed the highest-value order.
SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id
WHERE Orders.total_amount = (
    SELECT MAX(total_amount)
    FROM Orders
);