-- Queries 31-40: Users and their products
-- Assumed PostgreSQL columns: users(id, name, email);
-- products(id, name, price, category_id, user_id);
-- categories(id, name).
-- These queries require products.user_id to reference users.id.

-- 31. List each product with its user
SELECT p.name AS product, u.name AS user_name
FROM products p
JOIN users u ON u.id = p.user_id;

-- 32. Count products per user, including users with none
SELECT u.id, u.name, COUNT(p.id) AS product_count
FROM users u
LEFT JOIN products p ON p.user_id = u.id
GROUP BY u.id, u.name
ORDER BY product_count DESC;

-- 33. Find users who do not have products
SELECT u.*
FROM users u
LEFT JOIN products p ON p.user_id = u.id
WHERE p.id IS NULL;

-- 34. Find products without a matching user
SELECT p.*
FROM products p
LEFT JOIN users u ON u.id = p.user_id
WHERE u.id IS NULL;

-- 35. Count products per user and category
SELECT u.name AS user_name, c.name AS category, COUNT(p.id) AS product_count
FROM products p
JOIN users u ON u.id = p.user_id
JOIN categories c ON c.id = p.category_id
GROUP BY u.id, u.name, c.id, c.name
ORDER BY user_name, product_count DESC;

-- 36. List products in a named category
SELECT p.*
FROM products p
JOIN categories c ON c.id = p.category_id
WHERE c.name = 'Electronics';

-- 37. List products for a user with a specific email
SELECT p.*
FROM products p
JOIN users u ON u.id = p.user_id
WHERE u.email = 'user@example.com';

-- 38. Find users with more than five products
SELECT u.id, u.name, COUNT(p.id) AS product_count
FROM users u
JOIN products p ON p.user_id = u.id
GROUP BY u.id, u.name
HAVING COUNT(p.id) > 5;

-- 39. Sum listed product prices per user (not sales revenue)
SELECT u.id, u.name, SUM(p.price) AS total_listed_price
FROM users u
JOIN products p ON p.user_id = u.id
GROUP BY u.id, u.name
ORDER BY total_listed_price DESC;

-- 40. Show products with their category and user
SELECT p.name AS product, c.name AS category, u.name AS user_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
LEFT JOIN users u ON u.id = p.user_id
ORDER BY p.name;
