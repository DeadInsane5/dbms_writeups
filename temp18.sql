DELIMITER $$

CREATE TRIGGER check_price BEFORE INSERT ON product
FOR EACH ROW
BEGIN
    IF NEW.product_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: PRODUCT PRICE MUST BE GREATER THAN ZERO!';
    END IF;
END; $$

DELIMITER ;




CREATE TABLE customer_backup (
    customer_id INT,
    customer_name VARCHAR(100),
    customer_address VARCHAR(255),
    customer_contact VARCHAR(20),
    deleted_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
DELIMITER $$

CREATE TRIGGER backup_deleted_customer BEFORE DELETE ON customer
FOR EACH ROW
BEGIN
    INSERT INTO customer_backup (customer_id, customer_name, customer_address, customer_contact)
    VALUES (OLD.customer_id, OLD.customer_name, OLD.customer_address, OLD.customer_contact);
END; $$

DELIMITER ;





SET @order_count = 0;
DELIMITER $$

CREATE TRIGGER count_new_orders AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    SET @order_count = @order_count + 1;
END; $$

DELIMITER ;
SELECT @order_count AS 'Orders Placed This Session';
