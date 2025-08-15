-- Stored procedure to add sale and update stock
DELIMITER //
CREATE PROCEDURE AddSale(
    IN prod_id INT,
    IN cust_id INT,
    IN qty INT,
    IN s_date DATE
)
BEGIN
    INSERT INTO sales (product_id, customer_id, quantity, sale_date)
    VALUES (prod_id, cust_id, qty, s_date);
    
    UPDATE products
    SET stock = stock - qty
    WHERE product_id = prod_id;
END //
DELIMITER ;

-- Trigger to prevent negative stock
DELIMITER //
CREATE TRIGGER PreventNegativeStock
BEFORE UPDATE ON products
FOR EACH ROW
BEGIN
    IF NEW.stock < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock cannot be negative';
    END IF;
END //
DELIMITER ;
