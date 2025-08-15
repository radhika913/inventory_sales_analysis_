-- Example queries

-- 1. View inventory status
SELECT product_id, name, stock FROM products;

-- 2. Monthly sales report
SELECT MONTH(sale_date) AS month, SUM(quantity) AS total_sold, SUM(quantity * price) AS total_revenue
FROM sales
JOIN products USING(product_id)
GROUP BY month;

-- 3. Customer purchase history
SELECT c.name, p.name AS product, s.quantity, s.sale_date
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id;
