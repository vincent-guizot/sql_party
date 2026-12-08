-- Queries 41-50: Subqueries, summaries, and window functions
-- Assumed PostgreSQL columns: products(id, name, price, stock, category_id,
-- created_at); categories(id, name).

-- 41. Find products priced above the overall average
SELECT *
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 42. Find products priced above their category average
SELECT p.name, p.price, c.name AS category
FROM products p
JOIN categories c ON c.id = p.category_id
WHERE p.price > (
  SELECT AVG(p2.price)
  FROM products p2
  WHERE p2.category_id = p.category_id
);

-- 43. Find the highest-priced product or products in each category
SELECT p.*
FROM products p
WHERE p.price = (
  SELECT MAX(p2.price)
  FROM products p2
  WHERE p2.category_id = p.category_id
);

-- 44. Label products by price range
SELECT name, price,
       CASE
         WHEN price >= 1000000 THEN 'premium'
         WHEN price >= 250000 THEN 'mid-range'
         ELSE 'budget'
       END AS price_tier
FROM products;

-- 45. Summarize products and inventory per category
SELECT c.name,
       COUNT(p.id) AS product_count,
       COALESCE(AVG(p.price), 0) AS average_price,
       COALESCE(SUM(p.stock), 0) AS total_stock
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY product_count DESC;

-- 46. Find products added in the last 30 days
SELECT *
FROM products
WHERE created_at >= CURRENT_DATE - INTERVAL '30 days'
ORDER BY created_at DESC;

-- 47. Rank products by price within each category
SELECT name, category_id, price,
       RANK() OVER (PARTITION BY category_id ORDER BY price DESC) AS price_rank
FROM products;

-- 48. Find the three most expensive products in each category
WITH ranked_products AS (
  SELECT p.*,
         ROW_NUMBER() OVER (
           PARTITION BY category_id
           ORDER BY price DESC
         ) AS position
  FROM products p
)
SELECT *
FROM ranked_products
WHERE position <= 3
ORDER BY category_id, position;

-- 49. Calculate each category's percentage of all products
SELECT c.name,
       COUNT(p.id) AS product_count,
       ROUND(
         100.0 * COUNT(p.id) / NULLIF((SELECT COUNT(*) FROM products), 0),
         2
       ) AS percentage
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY product_count DESC;

-- 50. Find the newest product in each category
WITH ranked_products AS (
  SELECT p.*,
         ROW_NUMBER() OVER (
           PARTITION BY category_id
           ORDER BY created_at DESC
         ) AS position
  FROM products p
)
SELECT *
FROM ranked_products
WHERE position = 1;
