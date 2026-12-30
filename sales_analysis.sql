-- SALES ANALYSIS SQL PROJECT
-- Author: Haji

-- 1. Create Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);

-- 2. Insert Sample Data
INSERT INTO sales VALUES
(1, 'Laptop', 'Electronics', 2, 80000),
(2, 'Mobile', 'Electronics', 5, 40000),
(3, 'Chair', 'Furniture', 4, 5000),
(4, 'Table', 'Furniture', 2, 12000),
(5, 'Headphones', 'Electronics', 3, 3000),
(6, 'Mouse', 'Accessories', 10, 1000),
(7, 'Keyboard', 'Accessories', 5, 2000);

-- 3. View All Sales
SELECT * FROM sales;

-- 4. Calculate Total Revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- 5. Find Top Selling Product
SELECT product_name, quantity
FROM sales
ORDER BY quantity DESC;

-- 6. Category Wise Revenue
SELECT category,
SUM(quantity * price) AS category_revenue
FROM sales
GROUP BY category;

-- 7. Average Product Price
SELECT AVG(price) AS average_price
FROM sales;
