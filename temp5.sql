SELECT product_name, product_price 
FROM product 
WHERE product_category IN (1, 5);
SELECT admin_name, admin_role 
FROM admin 
WHERE admin_role IN ('SuperAdmin', 'Manager');
SELECT product_name, product_price 
FROM product 
WHERE product_price BETWEEN 100.00 AND 1000.00;
SELECT order_id, order_date 
FROM orders 
WHERE order_date BETWEEN '2024-03-01 00:00:00' AND '2024-03-02 23:59:59';
SELECT customer_name 
FROM customer 
WHERE customer_name LIKE 'J%';
SELECT website_url 
FROM website 
WHERE website_url LIKE '%.com';
SELECT customer_name 
FROM customer 
WHERE customer_name LIKE 'Pa_';
SELECT admin_name, admin_role 
FROM admin 
WHERE admin_role LIKE 'Suppor_';

Q1: Display the names and prices of products belonging to categories 1 or 5.
	Ans : SELECT product_name, product_price FROM product WHERE product_category IN (1, 5);
Q2: Retrieve the names and roles of administrators who are either a 'SuperAdmin' or a 'Manager'.
	Ans : SELECT admin_name, admin_role FROM admin WHERE admin_role IN ('SuperAdmin', 'Manager');
Q3: List the names and prices of products that cost between 100.00 and 1000.00.
	Ans : SELECT product_name, product_price FROM product WHERE product_price BETWEEN 100.00 AND 1000.00;
Q4: Find all order IDs and dates for orders placed between March 1st and March 2nd, 2024.
	Ans : SELECT order_id, order_date FROM orders WHERE order_date BETWEEN '2024-03-01 00:00:00' AND '2024-03-02 23:59:59';
Q5: Retrieve the names of all customers whose names start with the letter 'J'.
	Ans : SELECT customer_name FROM customer WHERE customer_name LIKE 'J%';
Q6: List the URLs of all websites that end with '.com'.
	Ans : SELECT website_url FROM website WHERE website_url LIKE '%.com';
Q7: Find the names of customers that are exactly three characters long and start with 'Pa'.
	Ans : SELECT customer_name FROM customer WHERE customer_name LIKE 'Pa_';
Q8: Retrieve the names and roles of administrators whose role starts with 'Suppor' followed by exactly one character.
	Ans : SELECT admin_name, admin_role FROM admin WHERE admin_role LIKE 'Suppor_';
