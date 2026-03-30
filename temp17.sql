DELIMITER //

CREATE FUNCTION get_order_age_years(order_date_val DATETIME) RETURNS INT DETERMINISTIC
BEGIN
  DECLARE current_dt DATE;
  
  -- Get the current system date
  SELECT CURRENT_DATE() INTO current_dt;
  
  -- Return the difference in years
  RETURN YEAR(current_dt) - YEAR(order_date_val);
END //

DELIMITER ;

SELECT 
    order_id, 
    order_date, 
    customer_id, 
    get_order_age_years(order_date) AS 'years_since_order' 
FROM orders;
