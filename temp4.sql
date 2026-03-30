SELECT admin_name, admin_role FROM admin;
SELECT website_url, contact_no FROM website;
SELECT product_name, product_price FROM product;
SELECT customer_name, customer_contact FROM customer;
SELECT category_id, category_name FROM category;
SELECT * FROM product 
WHERE product_price > 500.00;
SELECT customer_name, customer_address 
FROM customer 
WHERE customer_address LIKE '%Scranton%';
SELECT * FROM admin 
WHERE admin_role = 'SuperAdmin';
SELECT * FROM orders 
WHERE order_date >= '2024-03-02';
SELECT supplier_name, supplier_address 
FROM supplier 
WHERE supplier_name LIKE '%Tech%';


Q1: Retrieve the names and roles of all administrators.
	Ans : SELECT admin_name, admin_role FROM admin;
Q2: List the website URLs and their corresponding contact numbers.
	Ans : SELECT website_url, contact_no FROM website;
Q3: Display the names and prices of all products.
	Ans : SELECT product_name, product_price FROM product;
Q4: Get the name and contact information for every customer.
	Ans : SELECT customer_name, customer_contact FROM customer;
Q5: Retrieve all category IDs and their names.
	Ans : SELECT category_id, category_name FROM category;
Q6: List all details for products that cost more than 500.00.
	Ans : SELECT * FROM product WHERE product_price > 500.00;
Q7: Find the names and addresses of customers living in 'Scranton'.
	Ans : SELECT customer_name, customer_address FROM customer WHERE customer_address LIKE '%Scranton%';
Q8: Show all information for administrators with the 'SuperAdmin' role.
	Ans : SELECT * FROM admin WHERE admin_role = 'SuperAdmin';
Q9: Retrieve all orders placed on or after March 2nd, 2024.
	Ans : SELECT * FROM orders WHERE order_date >= '2024-03-02';
Q10: List the names and addresses of suppliers that have 'Tech' in their name.
	Ans : SELECT supplier_name, supplier_address FROM supplier WHERE supplier_name LIKE '%Tech%';
