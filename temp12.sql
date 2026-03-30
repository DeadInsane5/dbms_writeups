SELECT admin_name AS "Name", "Staff" AS "Type" FROM admin
UNION
SELECT customer_name, "Customer" FROM customer;
SELECT supplier_address AS "Location" FROM supplier
UNION
SELECT customer_address FROM customer;
SELECT product_name AS "Entry Name" FROM product
UNION
SELECT category_name FROM category;
SELECT order_id FROM orders
UNION
SELECT order_id FROM payment;
SELECT admin_name FROM admin
INTERSECT
SELECT customer_name FROM customer;
SELECT supplier_address FROM supplier
INTERSECT
SELECT customer_address FROM customer;
SELECT product_id FROM cart_items
INTERSECT
SELECT product_id FROM order_items;
SELECT website_id FROM category
INTERSECT
SELECT website_id FROM website;
SELECT customer_id FROM customer
EXCEPT
SELECT customer_id FROM orders;
SELECT product_id FROM product
EXCEPT
SELECT product_id FROM cart_items;
SELECT admin_id FROM admin
EXCEPT
SELECT admin_id FROM website;
SELECT category_id FROM category
EXCEPT
SELECT product_category FROM product;


Q1: Create a combined list of names from both the administrator and customer tables, labeling them as "Staff" or "Customer".
	Ans : SELECT admin_name AS "Name", "Staff" AS "Type" FROM admin UNION SELECT customer_name, "Customer" FROM customer;
Q2: Merge all unique addresses from both the supplier and customer tables into a single "Location" column.
	Ans : SELECT supplier_address AS "Location" FROM supplier UNION SELECT customer_address FROM customer;
Q3: Combine all product names and category names into a single list of entry names.
	Ans : SELECT product_name AS "Entry Name" FROM product UNION SELECT category_name FROM category;
Q4: List all unique order IDs present in either the orders table or the payment table.
	Ans : SELECT order_id FROM orders UNION SELECT order_id FROM payment;

Q5: Find names that appear in both the administrator table and the customer table.
	Ans : SELECT admin_name FROM admin INTERSECT SELECT customer_name FROM customer;
Q6: Identify any addresses that are shared by both a supplier and a customer.
	Ans : SELECT supplier_address FROM supplier INTERSECT SELECT customer_address FROM customer;
Q7: List product IDs that are present in both the cart items and the finalized order items.
	Ans : SELECT product_id FROM cart_items INTERSECT SELECT product_id FROM order_items;
Q8: Find website IDs that exist in both the category and the website tables.
	Ans : SELECT website_id FROM category INTERSECT SELECT website_id FROM website;

Q9: List the IDs of customers who have registered but have never placed an order.
	Ans : SELECT customer_id FROM customer EXCEPT SELECT customer_id FROM orders;
Q10: Identify products that have never been added to any user's cart.
	Ans : SELECT product_id FROM product EXCEPT SELECT product_id FROM cart_items;
Q11: Find the IDs of administrators who are not currently assigned to manage any website.
	Ans : SELECT admin_id FROM admin EXCEPT SELECT admin_id FROM website;
Q12: List category IDs that do not have any products currently assigned to them.
	Ans : SELECT category_id FROM category EXCEPT SELECT product_category FROM product;
