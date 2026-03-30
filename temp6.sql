SELECT 
    admin_name AS "Staff Member", 
    admin_role AS "Position" 
FROM admin;
SELECT 
    product_name, 
    product_price AS "Original Price", 
    product_price * 0.15 AS "Estimated Tax",
    product_price * 1.15 AS "Total Cost"
FROM product;
SELECT 
    p.product_name, 
    p.product_price 
FROM product AS p 
WHERE p.product_price > 100;
SELECT 
    order_id AS "Invoice #", 
    payment_amount AS "USD Amount", 
    payment_date AS "Processed At" 
FROM payment;

Q1: Retrieve administrator names and roles, labeling the columns as "Staff Member" and "Position" respectively.
	Ans : SELECT admin_name AS "Staff Member", admin_role AS "Position" FROM admin;
Q2: Display the product name, the original price, an estimated tax of 15%, and the total cost including tax for all products.
	Ans : SELECT product_name, product_price AS "Original Price", product_price * 0.15 AS "Estimated Tax", product_price * 1.15 AS "Total Cost" FROM product;
Q3: List the names and prices of products costing more than 100, using "p" as a table alias for the product table.
	Ans : SELECT p.product_name, p.product_price FROM product AS p WHERE p.product_price > 100;
Q4: Retrieve order IDs, payment amounts, and payment dates, aliasing them as "Invoice #", "USD Amount", and "Processed At".
	Ans : SELECT order_id AS "Invoice #", payment_amount AS "USD Amount", payment_date AS "Processed At" FROM payment;
