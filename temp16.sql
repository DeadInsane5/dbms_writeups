-- 1. Create or Replace the Procedure
CREATE OR REPLACE PROCEDURE ADJUST_PRICE(
    pid IN NUMBER, 
    amt IN NUMBER, 
    updated_price OUT NUMBER
)
IS
BEGIN
    -- Update the product price based on the ID provided
    UPDATE product 
    SET product_price = product_price + amt 
    WHERE product_id = pid;

    -- Save the changes
    COMMIT;

    -- Fetch the new price into the output variable
    SELECT product_price INTO updated_price 
    FROM product 
    WHERE product_id = pid;
END;

VARIABLE v_new_price NUMBER;

EXECUTE ADJUST_PRICE(5, 50, :v_new_price);

SELECT product_name, product_price 
FROM product 
WHERE product_id = 5;

PRINT :v_new_price;
