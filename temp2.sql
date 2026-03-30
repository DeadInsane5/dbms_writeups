INSERT INTO admin (admin_name, admin_role) VALUES 
('Alice Johnson', 'SuperAdmin'),
('Bob Smith', 'Manager'),
('Charlie Brown', 'Editor'),
('Diana Prince', 'Support'),
('Ethan Hunt', 'Analyst');
INSERT INTO website (website_url, contact_no, admin_id) VALUES 
('https://techgear.com', '555-0101', 1),
('https://fashionhub.net', '555-0102', 2),
('https://homedecor.org', '555-0103', 3),
('https://beautypoint.biz', '555-0104', 1),
('https://gadgetworld.io', '555-0105', 4);
INSERT INTO category (category_name, website_id) VALUES 
('Laptops', 1),
('Dresses', 2),
('Kitchenware', 3),
('Skincare', 4),
('Smartphones', 5),
('Audio Gear', 1);
INSERT INTO supplier (supplier_name, supplier_address) VALUES 
('Global Tech Inc.', '123 Silicon Valley, CA'),
('Elite Apparel Ltd.', '456 Fashion Ave, NY'),
('Home Essentials Co.', '789 Oak St, TX'),
('Glow Cosmetics', '101 Beauty Lane, FL'),
('SoundWave Systems', '202 Audio Blvd, WA');
INSERT INTO product (product_name, product_price, product_category, supplier_id) VALUES 
('MacBook Pro 14', 1999.99, 1, 1),
('Summer Floral Dress', 49.50, 2, 2),
('Air Fryer Pro', 120.00, 3, 3),
('Hydrating Serum', 25.00, 4, 4),
('iPhone 15', 999.00, 5, 1),
('Bluetooth Headphones', 150.00, 6, 5);
INSERT INTO customer (customer_name, customer_address, customer_contact) VALUES 
('John Doe', '10 Main St, Boston', '123-456-7890'),
('Jane Smith', '20 High Rd, London', '234-567-8901'),
('Michael Scott', '1725 Slough Ave, Scranton', '345-678-9012'),
('Pam Beesly', '1725 Slough Ave, Scranton', '456-789-0123'),
('Dwight Schrute', 'Beets Farm, PA', '567-890-1234');
INSERT INTO cart (customer_id) VALUES (1), (2), (3), (4), (5);
INSERT INTO orders (order_date, customer_id) VALUES 
('2024-03-01 10:30:00', 1),
('2024-03-01 11:15:00', 2),
('2024-03-02 09:00:00', 3),
('2024-03-02 14:45:00', 4),
('2024-03-03 16:20:00', 5);
INSERT INTO payment (payment_amount, order_id) VALUES 
(1999.99, 1),
(49.50, 2),
(120.00, 3),
(25.00, 4),
(1149.00, 5);
INSERT INTO tracking (courier_name, order_id) VALUES 
('FedEx', 1),
('UPS', 2),
('DHL', 3),
('USPS', 4),
('Amazon Logistics', 5);
INSERT INTO order_items (order_quantity, price_at_purchase, order_id, product_id) VALUES 
(1, 1999.99, 1, 1), -- Order 1: 1 MacBook
(1, 49.50, 2, 2),   -- Order 2: 1 Dress
(1, 120.00, 3, 3),  -- Order 3: 1 Air Fryer
(1, 25.00, 4, 4),   -- Order 4: 1 Serum
(1, 999.00, 5, 5),  -- Order 5: 1 iPhone
(1, 150.00, 5, 6);  -- Order 5: Also 1 Headphones
INSERT INTO cart_items (cart_quantity, cart_id, product_id) VALUES 
(1, 1, 5), -- John has an iPhone in his cart
(2, 2, 4), -- Jane has 2 Serums in her cart
(1, 3, 1), -- Michael has a MacBook in his cart
(1, 4, 2), -- Pam has a Dress in her cart
(3, 5, 6); -- Dwight has 3 Headphones in his cart

SELECT * FROM admin;
SELECT * FROM website;
SELECT * FROM category;
SELECT * FROM supplier;
SELECT * FROM product;
SELECT * FROM customer;
SELECT * FROM cart;
SELECT * FROM orders;
SELECT * FROM payment;
SELECT * FROM tracking;
SELECT * FROM order_items;
SELECT * FROM cart_items;
