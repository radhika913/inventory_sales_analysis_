-- procedures_triggers.sql
-- Stored Procedure to get customer purchase history
DELIMITER //
CREATE PROCEDURE GetCustomerHistory(IN cust_id INT)
BEGIN
    SELECT sales.sale_id, products.product_name, sales.quantity, sales.sale_date
    FROM sales
    JOIN products ON sales.product_id = products.product_id
    WHERE sales.customer_id = cust_id;
END //
DELIMITER ;

-- Trigger to update stock after sale
DELIMITER //
CREATE TRIGGER update_stock_after_sale
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END //
DELIMITER ;
