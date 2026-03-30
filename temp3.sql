UPDATE customer
SET customer_address = '42 Wallaby Way, Sydney'
WHERE customer_name = 'John Doe';
SELECT customer_name, customer_address FROM customer WHERE customer_name = 'John Doe';
UPDATE product
SET product_price = product_price * 1.10
WHERE product_category = 1;
SELECT product_id, product_name, product_price FROM product WHERE product_category = 1;
UPDATE admin
SET admin_role = 'Global Director'
WHERE admin_name = 'Alice Johnson';
SELECT admin_name, admin_role FROM admin WHERE admin_name = 'Alice Johnson';
UPDATE website
SET contact_no = '555-9999'
WHERE website_url = 'https://techgear.com';
SELECT website_url, contact_no FROM website WHERE website_url = 'https://techgear.com';
UPDATE cart_items
SET cart_quantity = 1
WHERE cart_id = 5 AND product_id = 6;
SELECT cart_id, product_id, cart_quantity FROM cart_items WHERE cart_id = 5 AND product_id = 6;
DELETE FROM cart_items
WHERE cart_id = 1 AND product_id = 5;
SELECT * FROM cart_items WHERE cart_id = 1;
DELETE FROM tracking
WHERE tracking_id = 3;
SELECT * FROM tracking WHERE tracking_id = 3;
DELETE FROM payment
WHERE payment_id = 2;
SELECT * FROM payment WHERE payment_id = 2;
DELETE FROM order_items
WHERE order_id = 5 AND product_id = 6;
SELECT * FROM order_items WHERE order_id = 5;


Q1: Update the address for customer 'John Doe' to '42 Wallaby Way, Sydney'.

	Ans : UPDATE customer SET customer_address = '42 Wallaby Way, Sydney' WHERE customer_name = 'John Doe';

Q2: Increase the price of products in category 1 by 10%.

	Ans : UPDATE product SET product_price = product_price * 1.10 WHERE product_category = 1;

Q3: Change the role of admin 'Alice Johnson' to 'Global Director'.

	Ans : UPDATE admin SET admin_role = 'Global Director' WHERE admin_name = 'Alice Johnson';

Q4: Update the contact number to '555-9999' for the website '[https://techgear.com](https://techgear.com)'.

	Ans : UPDATE website SET contact_no = '555-9999' WHERE website_url = '[https://techgear.com](https://techgear.com)';

Q5: Set the quantity to 1 for product 6 in cart 5.

	Ans : UPDATE cart_items SET cart_quantity = 1 WHERE cart_id = 5 AND product_id = 6;

Q6: Remove product 5 from cart 1.

	Ans : DELETE FROM cart_items WHERE cart_id = 1 AND product_id = 5;

Q7: Delete the tracking record with ID 3.

	Ans : DELETE FROM tracking WHERE tracking_id = 3;

Q8: Delete the payment record with ID 2.

	Ans : DELETE FROM payment WHERE payment_id = 2;

Q9: Remove product 6 from order 5.

	Ans : DELETE FROM order_items WHERE order_id = 5 AND product_id = 6;
