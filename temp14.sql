CREATE VIEW product_catalog AS
SELECT 
    p.product_id, 
    p.product_name, 
    p.product_price, 
    c.category_name, 
    s.supplier_name
FROM product p
JOIN category c ON p.product_category = c.category_id
JOIN supplier s ON p.supplier_id = s.supplier_id;
SELECT * FROM product_catalog WHERE product_price < 100;
CREATE VIEW order_summary AS
SELECT 
    o.order_id, 
    o.order_date, 
    cust.customer_name, 
    pay.payment_amount,
    t.courier_name
FROM orders o
JOIN customer cust ON o.customer_id = cust.customer_id
LEFT JOIN payment pay ON o.order_id = pay.order_id
LEFT JOIN tracking t ON o.order_id = t.order_id;
SELECT customer_name, payment_amount FROM order_summary;
CREATE VIEW order_summary AS
SELECT 
    o.order_id, 
    o.order_date, 
    cust.customer_name, 
    pay.payment_amount,
    t.courier_name
FROM orders o
JOIN customer cust ON o.customer_id = cust.customer_id
LEFT JOIN payment pay ON o.order_id = pay.order_id
LEFT JOIN tracking t ON o.order_id = t.order_id;
SELECT customer_name, payment_amount FROM order_summary;
CREATE VIEW website_admin_list AS
SELECT 
    w.website_url, 
    w.contact_no AS "Support Line", 
    a.admin_name, 
    a.admin_role
FROM website w
JOIN admin a ON w.admin_id = a.admin_id;
SELECT * FROM website_admin_list WHERE admin_role = 'SuperAdmin';
