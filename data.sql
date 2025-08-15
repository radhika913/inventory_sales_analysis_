-- Sample data
INSERT INTO products (name, category, price, stock) VALUES
('Laptop', 'Electronics', 55000, 10),
('Phone', 'Electronics', 20000, 25),
('Desk Chair', 'Furniture', 5000, 15);

INSERT INTO customers (name, email, phone) VALUES
('Rohan Mehta', 'rohan@example.com', '9876543210'),
('Priya Sharma', 'priya@example.com', '9123456780');

INSERT INTO sales (product_id, customer_id, quantity, sale_date) VALUES
(1, 1, 2, '2025-08-01'),
(2, 2, 1, '2025-08-05'),
(3, 1, 4, '2025-08-10');
