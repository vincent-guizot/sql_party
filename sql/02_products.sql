-- Queries 11-20: Products
-- Assumed PostgreSQL columns: products(id, name, description, price, stock,
-- category_id, user_id, created_at).

-- 11. List products alphabetically
SELECT * FROM products ORDER BY name;

-- 12. Show the 10 most expensive products
SELECT * FROM products ORDER BY price DESC LIMIT 10;

-- 13. Show the 10 least expensive products
SELECT * FROM products ORDER BY price ASC LIMIT 10;

-- 14. Find products in a price range
SELECT *
FROM products
WHERE price BETWEEN 100000 AND 500000
ORDER BY price;

-- 15. Find products that are out of stock
SELECT * FROM products WHERE stock = 0;

-- 16. Find products with low stock
SELECT * FROM products WHERE stock BETWEEN 1 AND 10 ORDER BY stock;

-- 17. Count all products
SELECT COUNT(*) AS total_products FROM products;

-- 18. Calculate average, minimum, and maximum product prices
SELECT AVG(price) AS average_price,
       MIN(price) AS lowest_price,
       MAX(price) AS highest_price
FROM products;

-- 19. Calculate total inventory
SELECT SUM(stock) AS total_stock FROM products;

-- 20. Search product names and descriptions
SELECT *
FROM products
WHERE name ILIKE '%wireless%'
   OR description ILIKE '%wireless%';
