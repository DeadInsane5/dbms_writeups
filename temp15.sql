SELECT product_name, product_price, 
       ABS(product_price - 100) AS price_variance
FROM product;
SELECT product_name, 
       CEILING(product_price) AS round_up_price 
FROM product;
SELECT product_name, 
       FLOOR(product_price) AS base_price 
FROM product;
SELECT product_name, 
       ROUND(product_price, 0) AS rounded_price 
FROM product;
SELECT product_name, 
       SQRT(product_price) AS price_root 
FROM product;
SELECT product_name, product_price 
FROM product 
ORDER BY RAND() 
LIMIT 1;

--

SELECT admin_name, 
       ASCII(admin_name) AS first_char_ascii 
FROM admin;
SELECT CONCAT(admin_name, ' - Role: ', admin_role) AS admin_profile 
FROM admin;
SELECT customer_name, 
       INSERT(customer_contact, 5, 3, 'XXX') AS masked_contact 
FROM customer;
SELECT website_url, 
       INSTR(website_url, '.') AS dot_position 
FROM website;
SELECT supplier_name, 
       REVERSE(supplier_name) AS reversed_name 
FROM supplier;
SELECT customer_name, 
       RIGHT(customer_contact, 4) AS last_four_digits 
FROM customer;






Q1: Display product names, prices, and the absolute difference between each price and 100.
	Ans : SELECT product_name, product_price, ABS(product_price - 100) AS price_variance FROM product;
Q2: List product names and their prices rounded up to the nearest whole integer.
	Ans : SELECT product_name, CEILING(product_price) AS round_up_price FROM product;
Q3: Show product names and their prices rounded down to the nearest whole integer.
	Ans : SELECT product_name, FLOOR(product_price) AS base_price FROM product;
Q4: Retrieve product names and their prices rounded to zero decimal places.
	Ans : SELECT product_name, ROUND(product_price, 0) AS rounded_price FROM product;
Q5: Calculate the square root of the price for each product.
	Ans : SELECT product_name, SQRT(product_price) AS price_root FROM product;
Q6: Select a single random product from the product table.
	Ans : SELECT product_name, product_price FROM product ORDER BY RAND() LIMIT 1;


Q1: Retrieve the name of each administrator and the ASCII value of its first character.
	Ans : SELECT admin_name, ASCII(admin_name) AS first_char_ascii FROM admin;
Q2: Combine the administrator name and role into a single string labeled as "admin_profile".
	Ans : SELECT CONCAT(admin_name, ' - Role: ', admin_role) AS admin_profile FROM admin;
Q3: Display customer names and their contact information with three characters masked by 'XXX' starting at the 5th position.
	Ans : SELECT customer_name, INSERT(customer_contact, 5, 3, 'XXX') AS masked_contact FROM customer;
Q4: Find the numerical position of the first dot ('.') within each website URL.
	Ans : SELECT website_url, INSTR(website_url, '.') AS dot_position FROM website;
Q5: List all supplier names alongside their names spelled backwards.
	Ans : SELECT supplier_name, REVERSE(supplier_name) AS reversed_name FROM supplier;
Q6: Retrieve the names of customers along with only the last four digits of their contact numbers.
	Ans : SELECT customer_name, RIGHT(customer_contact, 4) AS last_four_digits FROM customer;
