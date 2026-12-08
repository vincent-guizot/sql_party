-- Queries 21-30: Categories and their products
-- Assumed PostgreSQL columns: categories(id, name);
-- products(id, name, price, stock, category_id).

-- 21. List all categories alphabetically
SELECT * FROM categories ORDER BY name;

-- 22. Count all categories
SELECT COUNT(*) AS total_categories FROM categories;

-- 23. Count products per category, including empty categories
SELECT c.id, c.name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY product_count DESC;

-- 24. Find the category with the most products
SELECT c.id, c.name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY product_count DESC
LIMIT 1;

-- 25. Find categories without products
SELECT c.*
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
WHERE p.id IS NULL;

-- 26. Find products without a matching category
SELECT p.*
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE c.id IS NULL;

-- 27. Calculate average product price per category
SELECT c.name, AVG(p.price) AS average_price
FROM categories c
JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY average_price DESC;

-- 28. Find minimum and maximum product prices per category
SELECT c.name, MIN(p.price) AS lowest_price, MAX(p.price) AS highest_price
FROM categories c
JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name;

-- 29. Find categories with an average product price over 100,000
SELECT c.name, AVG(p.price) AS average_price
FROM categories c
JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
HAVING AVG(p.price) > 100000;

-- 30. Find the most expensive product in each category
SELECT DISTINCT ON (c.id) c.name AS category, p.name AS product, p.price
FROM products p
JOIN categories c ON c.id = p.category_id
ORDER BY c.id, p.price DESC;
