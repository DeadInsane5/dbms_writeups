SELECT 
    product_category AS "Category ID", 
    AVG(product_price) AS "Average Price"
FROM product
GROUP BY product_category
HAVING AVG(product_price) > 500.00;
SELECT 
    customer_id AS "Customer ID", 
    COUNT(order_id) AS "Order Count"
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 1;
SELECT 
    order_id AS "Order #", 
    SUM(order_quantity) AS "Total Items"
FROM order_items
GROUP BY order_id
HAVING SUM(order_quantity) > 1;
SELECT 
    supplier_id AS "Supplier ID", 
    COUNT(product_id) AS "Unique Products Supplied"
FROM product
GROUP BY supplier_id
HAVING COUNT(product_id) > 1;

Q1: List the category IDs where the average product price is greater than 500.00.
	Ans : SELECT product_category AS "Category ID", AVG(product_price) AS "Average Price" FROM product GROUP BY product_category HAVING AVG(product_price) > 500.00;
Q2: Identify customer IDs who have placed at least one order.
	Ans : SELECT customer_id AS "Customer ID", COUNT(order_id) AS "Order Count" FROM orders GROUP BY customer_id HAVING COUNT(order_id) >= 1;
Q3: Display the order numbers that contain a total of more than one item.
	Ans : SELECT order_id AS "Order #", SUM(order_quantity) AS "Total Items" FROM order_items GROUP BY order_id HAVING SUM(order_quantity) > 1;
Q4: Find the supplier IDs that supply more than one unique product.
	Ans : SELECT supplier_id AS "Supplier ID", COUNT(product_id) AS "Unique Products Supplied" FROM product GROUP BY supplier_id HAVING COUNT(product_id) > 1;
