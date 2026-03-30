SELECT COUNT(product_id) AS "Total Product Count" FROM product;
SELECT COUNT(*) AS "Total Customers" FROM customer;
SELECT COUNT(DISTINCT category_id) AS "Total Categories" FROM category;
SELECT COUNT(order_id) AS "Total Orders Placed" FROM orders;
SELECT SUM(payment_amount) AS "Total Revenue" FROM payment;
SELECT SUM(cart_quantity) AS "Total Items in Carts" FROM cart_items;
SELECT SUM(order_quantity) AS "Total Units Sold" FROM order_items;
SELECT SUM(product_price) AS "Gross Inventory Value" FROM product;
SELECT MAX(product_price) AS "Highest Price" FROM product;
SELECT MAX(payment_amount) AS "Largest Transaction" FROM payment;
SELECT MAX(order_date) AS "Last Order Date" FROM orders;
SELECT MAX(cart_quantity) AS "Max Items in Single Cart" FROM cart_items;
SELECT MIN(product_price) AS "Lowest Price" FROM product;
SELECT MIN(payment_amount) AS "Smallest Transaction" FROM payment;
SELECT MIN(order_date) AS "Store Launch Date" FROM orders;
SELECT MIN(order_quantity) AS "Minimum Order Quantity" FROM order_items;
SELECT AVG(product_price) AS "Average Product Price" FROM product;
SELECT AVG(payment_amount) AS "Average Order Value" FROM payment;
SELECT AVG(cart_quantity) AS "Avg Items Per Cart Entry" FROM cart_items;
SELECT AVG(price_at_purchase) AS "Avg Historical Sale Price" FROM order_items;

Q1: Count the total number of products available in the product table.
	Ans : SELECT COUNT(product_id) AS "Total Product Count" FROM product;
Q2: Find the total number of registered customers.
	Ans : SELECT COUNT(*) AS "Total Customers" FROM customer;
Q3: Count the total number of unique categories available.
	Ans : SELECT COUNT(DISTINCT category_id) AS "Total Categories" FROM category;
Q4: Get the total number of orders placed in the system.
	Ans : SELECT COUNT(order_id) AS "Total Orders Placed" FROM orders;

Q5: Calculate the total revenue generated from all payments.
	Ans : SELECT SUM(payment_amount) AS "Total Revenue" FROM payment;
Q6: Find the total number of items currently sitting in all user carts.
	Ans : SELECT SUM(cart_quantity) AS "Total Items in Carts" FROM cart_items;
Q7: Calculate the total number of units sold across all order items.
	Ans : SELECT SUM(order_quantity) AS "Total Units Sold" FROM order_items;
Q8: Get the total gross value of the entire product inventory.
	Ans : SELECT SUM(product_price) AS "Gross Inventory Value" FROM product;

Q9: Find the price of the most expensive product.
	Ans : SELECT MAX(product_price) AS "Highest Price" FROM product;
Q10: Retrieve the value of the largest transaction made.
	Ans : SELECT MAX(payment_amount) AS "Largest Transaction" FROM payment;
Q11: Find the date of the most recent order placed.
	Ans : SELECT MAX(order_date) AS "Last Order Date" FROM orders;
Q12: Determine the maximum quantity of a single item found in any cart.
	Ans : SELECT MAX(cart_quantity) AS "Max Items in Single Cart" FROM cart_items;

Q13: Find the price of the cheapest product in the store.
	Ans : SELECT MIN(product_price) AS "Lowest Price" FROM product;
Q14: Retrieve the value of the smallest transaction recorded.
	Ans : SELECT MIN(payment_amount) AS "Smallest Transaction" FROM payment;
Q15: Find the date of the very first order placed (Store Launch Date).
	Ans : SELECT MIN(order_date) AS "Store Launch Date" FROM orders;
Q16: Get the minimum quantity recorded in the order items table.
	Ans : SELECT MIN(order_quantity) AS "Minimum Order Quantity" FROM order_items;

Q17: Calculate the average price of all products.
	Ans : SELECT AVG(product_price) AS "Average Product Price" FROM product;
Q18: Find the average value of all successful payments.
	Ans : SELECT AVG(payment_amount) AS "Average Order Value" FROM payment;
Q19: Calculate the average quantity of items per cart entry.
	Ans : SELECT AVG(cart_quantity) AS "Avg Items Per Cart Entry" FROM cart_items;
Q20: Determine the average historical sale price from all recorded orders.
	Ans : SELECT AVG(price_at_purchase) AS "Avg Historical Sale Price" FROM order_items;
