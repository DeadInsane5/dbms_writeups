SELECT 
    product_category AS "Category ID", 
    COUNT(product_id) AS "Product Count"
FROM product
GROUP BY product_category;
SELECT 
    customer_id AS "Customer ID", 
    COUNT(order_id) AS "Total Orders Placed"
FROM orders
GROUP BY customer_id;
SELECT 
    order_id AS "Order #", 
    SUM(order_quantity * price_at_purchase) AS "Total Invoice Amount"
FROM order_items
GROUP BY order_id;
SELECT 
    supplier_id AS "Supplier ID", 
    ROUND(AVG(product_price), 2) AS "Avg Product Price"
FROM product
GROUP BY supplier_id;

Q1: Display the total number of products available in each category.
	Ans : SELECT product_category AS "Category ID", COUNT(product_id) AS "Product Count" FROM product GROUP BY product_category;
Q2: For each customer, count the total number of orders they have placed.
	Ans : SELECT customer_id AS "Customer ID", COUNT(order_id) AS "Total Orders Placed" FROM orders GROUP BY customer_id;
Q3: Calculate the total invoice amount for each order by summing the quantity multiplied by the purchase price.
	Ans : SELECT order_id AS "Order #", SUM(order_quantity * price_at_purchase) AS "Total Invoice Amount" FROM order_items GROUP BY order_id;
Q4: Show the average product price for each supplier, rounded to two decimal places.
	Ans : SELECT supplier_id AS "Supplier ID", ROUND(AVG(product_price), 2) AS "Avg Product Price" FROM product GROUP BY supplier_id;
