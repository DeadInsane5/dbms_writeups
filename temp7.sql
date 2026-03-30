SELECT product_name, product_price 
FROM product 
ORDER BY product_price DESC;
SELECT customer_name, customer_contact 
FROM customer 
ORDER BY customer_name ASC;
SELECT order_id, order_date, customer_id 
FROM orders 
ORDER BY order_date DESC;
SELECT product_category, product_name, product_price 
FROM product 
ORDER BY product_category ASC, product_price ASC;

Q1: List product names and prices, sorted from the most expensive to the cheapest.
	Ans : SELECT product_name, product_price FROM product ORDER BY product_price DESC;
Q2: Display customer names and contact details, sorted alphabetically by name.
	Ans : SELECT customer_name, customer_contact FROM customer ORDER BY customer_name ASC;
Q3: Retrieve order IDs, dates, and customer IDs, sorted with the most recent orders first.
	Ans : SELECT order_id, order_date, customer_id FROM orders ORDER BY order_date DESC;
Q4: List the category, name, and price for all products, sorted first by category and then by price in ascending order.
	Ans : SELECT product_category, product_name, product_price FROM product ORDER BY product_category ASC, product_price ASC;
