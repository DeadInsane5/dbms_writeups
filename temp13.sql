SELECT product_name, product_price 
FROM product 
WHERE product_price > (SELECT AVG(product_price) FROM product);
SELECT customer_name 
FROM customer 
WHERE customer_id IN (SELECT DISTINCT customer_id FROM orders);
SELECT 
    p.product_name, 
    (SELECT SUM(ci.cart_quantity) 
     FROM cart_items ci 
     WHERE ci.product_id = p.product_id) AS "Total in Carts"
FROM product p;
SELECT MAX(order_total) AS "Record Breaking Order"
FROM (
    SELECT SUM(order_quantity * price_at_purchase) AS order_total 
    FROM order_items 
    GROUP BY order_id
) AS order_summaries;

Q1: List the names and prices of products that cost more than the overall average product price.
	Ans : SELECT product_name, product_price FROM product WHERE product_price > (SELECT AVG(product_price) FROM product);
Q2: Retrieve the names of customers who have placed at least one order using a subquery.
	Ans : SELECT customer_name FROM customer WHERE customer_id IN (SELECT DISTINCT customer_id FROM orders);
Q3: Display each product name alongside a calculated column showing the total quantity of that specific product currently held in all user carts.
	Ans : SELECT p.product_name, (SELECT SUM(ci.cart_quantity) FROM cart_items ci WHERE ci.product_id = p.product_id) AS "Total in Carts" FROM product p;
Q4: Find the highest total order value by first calculating the sum of each individual order in a subquery.
	Ans : SELECT MAX(order_total) AS "Record Breaking Order" FROM (SELECT SUM(order_quantity * price_at_purchase) AS order_total FROM order_items GROUP BY order_id) AS order_summaries;
