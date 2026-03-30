SELECT p.product_name, c.category_name 
FROM product p
INNER JOIN category c ON p.product_category = c.category_id;
SELECT o.order_id, o.order_date, cust.customer_name 
FROM orders o
INNER JOIN customer cust ON o.customer_id = cust.customer_id;
SELECT w.website_url, a.admin_name, a.admin_role
FROM website w
INNER JOIN admin a ON w.admin_id = a.admin_id;
SELECT t.courier_name, o.order_id, c.customer_name
FROM tracking t
INNER JOIN orders o ON t.order_id = o.order_id
INNER JOIN customer c ON o.customer_id = c.customer_id;
SELECT c.customer_name, o.order_id 
FROM customer c
LEFT JOIN orders o ON c.customer_id = o.customer_id;
SELECT cat.category_name, p.product_name 
FROM category cat
LEFT JOIN product p ON cat.category_id = p.product_category;
SELECT s.supplier_name, p.product_name 
FROM supplier s
LEFT JOIN product p ON s.supplier_id = p.supplier_id;
SELECT c.cart_id, ci.product_id
FROM cart c
LEFT JOIN cart_items ci ON c.cart_id = ci.cart_id;
SELECT t.tracking_id, o.order_id 
FROM tracking t
RIGHT JOIN orders o ON t.order_id = o.order_id;
SELECT p.product_name, ci.cart_id 
FROM cart_items ci
RIGHT JOIN product p ON ci.product_id = p.product_id;
SELECT w.website_url, a.admin_name 
FROM website w
RIGHT JOIN admin a ON w.admin_id = a.admin_id;
SELECT p.payment_id, o.order_id 
FROM payment p
RIGHT JOIN orders o ON p.order_id = o.order_id;
SELECT customer.customer_name, orders.order_id
FROM customer
FULL OUTER JOIN orders ON customer.customer_id = orders.customer_id;
SELECT c.category_name, p.product_name FROM category c LEFT JOIN product p ON c.category_id = p.product_category
UNION
SELECT c.category_name, p.product_name FROM category c RIGHT JOIN product p ON c.category_id = p.product_category;
SELECT a.admin_name, w.website_url FROM admin a LEFT JOIN website w ON a.admin_id = w.admin_id
UNION
SELECT a.admin_name, w.website_url FROM admin a RIGHT JOIN website w ON a.admin_id = w.admin_id;
SELECT s.supplier_name, p.product_name FROM supplier s LEFT JOIN product p ON s.supplier_id = p.supplier_id
UNION
SELECT s.supplier_name, p.product_name FROM supplier s RIGHT JOIN product p ON s.supplier_id = p.supplier_id;
SELECT c1.customer_name AS "Person A", c2.customer_name AS "Person B", c1.customer_address
FROM customer c1
INNER JOIN customer c2 ON c1.customer_address = c2.customer_address
WHERE c1.customer_id < c2.customer_id;
SELECT p1.product_name, p2.product_name, p1.product_price
FROM product p1
INNER JOIN product p2 ON p1.product_price = p2.product_price
WHERE p1.product_id < p2.product_id;
SELECT a1.admin_name, a2.admin_name, a1.admin_role
FROM admin a1
INNER JOIN admin a2 ON a1.admin_role = a2.admin_role
WHERE a1.admin_id < a2.admin_id;
SELECT p1.product_name AS "Product", p2.product_name AS "Related Product", p1.product_category
FROM product p1
JOIN product p2 ON p1.product_category = p2.product_category
WHERE p1.product_id <> p2.product_id;


-- Inner Joins

Q1: Retrieve product names along with their corresponding category names.
	Ans : SELECT p.product_name, c.category_name FROM product p INNER JOIN category c ON p.product_category = c.category_id;
Q2: Display order IDs and dates alongside the names of the customers who placed them.
	Ans : SELECT o.order_id, o.order_date, cust.customer_name FROM orders o INNER JOIN customer cust ON o.customer_id = cust.customer_id;
Q3: List website URLs along with the name and role of the administrator managing them.
	Ans : SELECT w.website_url, a.admin_name, a.admin_role FROM website w INNER JOIN admin a ON w.admin_id = a.admin_id;
Q4: Show courier names, order IDs, and the names of the customers for all tracked shipments.
	Ans : SELECT t.courier_name, o.order_id, c.customer_name FROM tracking t INNER JOIN orders o ON t.order_id = o.order_id INNER JOIN customer c ON o.customer_id = c.customer_id;

-- Left & Right Joins

Q5: List all customers and any order IDs they have placed (including customers who haven't ordered yet).
	Ans : SELECT c.customer_name, o.order_id FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id;
Q6: Show all category names and any products belonging to them, including empty categories.
	Ans : SELECT cat.category_name, p.product_name FROM category cat LEFT JOIN product p ON cat.category_id = p.product_category;
Q7: List all suppliers and the products they supply, ensuring suppliers with no products are still shown.
	Ans : SELECT s.supplier_name, p.product_name FROM supplier s LEFT JOIN product p ON s.supplier_id = p.supplier_id;
Q8: Display all cart IDs and the product IDs they contain, including empty carts.
	Ans : SELECT c.cart_id, ci.product_id FROM cart c LEFT JOIN cart_items ci ON c.cart_id = ci.cart_id;
Q9: Show all order IDs and their tracking information, including orders that haven't been assigned a tracking ID yet.
	Ans : SELECT t.tracking_id, o.order_id FROM tracking t RIGHT JOIN orders o ON t.order_id = o.order_id;
Q10: List all products and their associated cart IDs, including products that are not in any user's cart.
	Ans : SELECT p.product_name, ci.cart_id FROM cart_items ci RIGHT JOIN product p ON ci.product_id = p.product_id;
Q11: Display all administrator names and the website URLs they manage, including admins without assigned websites.
	Ans : SELECT w.website_url, a.admin_name FROM website w RIGHT JOIN admin a ON w.admin_id = a.admin_id;
Q12: Retrieve all order IDs and any associated payment IDs, ensuring orders without payments are included.
	Ans : SELECT p.payment_id, o.order_id FROM payment p RIGHT JOIN orders o ON p.order_id = o.order_id;

-- Full Joins & Unions

Q13: List all customers and all orders, matching them where possible and showing unmatched rows from both tables.
	Ans : SELECT customer.customer_name, orders.order_id FROM customer FULL OUTER JOIN orders ON customer.customer_id = orders.customer_id;
Q14: Combine results to show all categories and products, simulating a full outer join using a UNION.
	Ans : SELECT c.category_name, p.product_name FROM category c LEFT JOIN product p ON c.category_id = p.product_category UNION SELECT c.category_name, p.product_name FROM category c RIGHT JOIN product p ON c.category_id = p.product_category;
Q15: Show a complete list of all administrators and all websites by merging left and right join results.
	Ans : SELECT a.admin_name, w.website_url FROM admin a LEFT JOIN website w ON a.admin_id = w.admin_id UNION SELECT a.admin_name, w.website_url FROM admin a RIGHT JOIN website w ON a.admin_id = w.admin_id;
Q16: Provide a full list of all suppliers and all products using a UNION of joins.
	Ans : SELECT s.supplier_name, p.product_name FROM supplier s LEFT JOIN product p ON s.supplier_id = p.supplier_id UNION SELECT s.supplier_name, p.product_name FROM supplier s RIGHT JOIN product p ON s.supplier_id = p.supplier_id;

-- Self Joins

Q17: Find pairs of different customers who share the same living address.
	Ans : SELECT c1.customer_name AS "Person A", c2.customer_name AS "Person B", c1.customer_address FROM customer c1 INNER JOIN customer c2 ON c1.customer_address = c2.customer_address WHERE c1.customer_id < c2.customer_id;
Q18: Identify pairs of distinct products that have the exact same price.
	Ans : SELECT p1.product_name, p2.product_name, p1.product_price FROM product p1 INNER JOIN product p2 ON p1.product_price = p2.product_price WHERE p1.product_id < p2.product_id;
Q19: Find different administrators who hold the same organizational role.
	Ans : SELECT a1.admin_name, a2.admin_name, a1.admin_role FROM admin a1 INNER JOIN admin a2 ON a1.admin_role = a2.admin_role WHERE a1.admin_id < a2.admin_id;
Q20: List products that belong to the same category as other products, excluding matches with themselves.
	Ans : SELECT p1.product_name AS "Product", p2.product_name AS "Related Product", p1.product_category FROM product p1 JOIN product p2 ON p1.product_category = p2.product_category WHERE p1.product_id <> p2.product_id;
