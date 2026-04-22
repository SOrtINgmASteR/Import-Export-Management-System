-- Basic Aritmatics
SELECT employee_id, 1.5 "Bonus", (salary * 12 * 1.5)"Annual Salary" 
FROM employees;

SELECT supervisor_id, 1.7 "Bonus", (salary * 12 * 1.7)"Annual Salary" 
FROM supervisors;

-- String Fnctions

SELECT employee_id, CONCAT(first_name, " ", last_name) "Full Name", gender
FROM employees;

SELECT supervisor_id, CONCAT(first_name, " ", last_name) "Full Name", gender
FROM supervisors;

SELECT employee_id, CONCAT(first_name, " ", last_name) "Full Name", gender
FROM employees
WHERE CONCAT(first_name, " ", last_name) LIKE "S%";

SELECT country_id, country_name
FROM countries
WHERE country_name LIKE "U%";

SELECT CONCAT(first_name, " ", last_name) "Substring", SUBSTR(CONCAT(first_name, " ", last_name), 2, 6) "Substring"
FROM employees; 

SELECT country_name, LOWER(country_name) "Country name", Upper(country_name) "Country name"
FROM countries;

SELECT CONCAT(first_name, " ", last_name)"Fullname", INSTR(CONCAT(first_name, " ", last_name), "a")"Pattern Index"
FROM employees;

SELECT CONCAT(first_name, " ", last_name)"Fullname", REPLACE(CONCAT(first_name, " ", last_name), "a", "xo")"Pattern Replace"
FROM employees;

-- Conditionals (Where, Between, IN)
SELECT * 
FROM orders
WHERE customer_id = 4001 OR customer_id = 4007;

SELECT *
FROM warehouse
WHERE capacity >= 500 && capacity <= 2000;
 
SELECT * 
FROM employees
WHERE salary BETWEEN 25000 AND 35000;

SELECT * 
FROM supervisors
WHERE joining_date IN('2014-01-01', '2015-02-03');

SELECT *
FROM products
WHERE supplier_id IN(5001, 5002, 5003);

SELECT * 
FROM payments
WHERE amount BETWEEN 200000 AND 400000;

-- Aggregate function

SELECT MAX(salary) "Maximum Salary"
FROM supervisors;

SELECT MIN(salary) "Minimum Salary"
FROM employees;

SELECT COUNT(DISTINCT authority_id)"Distinct Authority"
FROM ImportDucuments;

SELECT SUM(salary) "Monthly Total salary"
FROM employees;

SELECT AVG(salary) "Average salary"
FROM supervisors;

-- Group By & Order By

SELECT * 
FROM payments
ORDER BY amount DESC;

SELECT order_id, review_statement, stars
FROM productreview
ORDER BY stars;

SELECT joining_date
FROM employees
GROUP BY joining_date;

SELECT country_id, SUM(amount)"Total Amount" 
FROM payments
GROUP BY country_id
ORDER BY SUM(amount);

SELECT customer_id, MIN(untis), MIN(untis) 
FROM orders
GROUP BY customer_id
ORDER BY MIN(untis);

SELECT gender, MAX(salary), MIN(salary)
FROM employees
GROUP BY gender
ORDER BY MAX(salary);

SELECT customer_id, SUM(amount)
FROM payments
GROUP BY customer_id
Having SUM(amount) < 4500000;


-- Join Operations

SELECT p.product_id "Product_id", s.supplier_id "Supplier_id"
FROM products p
JOIN suppliers s
ON p.supplier_id = s.supplier_id;

SELECT o.order_id "Order_id", c.customer_id "Customer_id" 
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

SELECT p.payment_id "Payment_id", c.customer_id "Customer_id"
FROM payments p
JOIN customers c
ON p.customer_id = c.customer_id;

SELECT w.warehouse_id "warehouse_id", a.administration_id "administration_id"
FROM warehouse w
JOIN administration a
ON w.authority_id = a.administration_id;

SELECT a.administration_id, MAX(e.salary) "Max Salary"
FROM employees e 
JOIN administration a
ON a.administration_id = e.administration_id
GROUP BY e.administration_id;

SELECT a.administration_id, MIN(s.salary) "Minimum Salary"
FROM supervisors s
JOIN administration a
ON a.administration_id = s.administration_id
GROUP BY administration_id
ORDER BY MIN(salary) DESC;

SELECT s.supervisor_id, COUNT(e.employee_id) "Number of Employees"
FROM supervisors s
LEFT JOIN employees e
ON s.supervisor_id = e.supervisor_id
GROUP BY supervisor_id;

SELECT c.customer_id, COUNT(o.order_id) "Number of orders"
FROM customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY customer_id
ORDER BY COUNT(o.order_id) DESC;

SELECT c.country_id, w.warehouse_id, c.country_name
FROM warehouse w
RIGHT JOIN countries c
ON w.location = c.country_name;

SELECT c.customer_id "Customer_id", SUM(p.amount) "Total Amount"
FROM payments p
JOIN customers c
ON p.customer_id = c.customer_id
GROUP BY p.customer_id;

SELECT o.order_id, s.product_id, c.customer_id
FROM orders o
JOIN shipments s ON s.order_id = o.order_id
JOIN customers c ON c.customer_id = o.customer_id;

SELECT o.order_id, (o.untis * p.unit_price) "Bill"
FROM orders o
JOIN products p
ON o.product_id = p.product_id;











