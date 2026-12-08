-- Queries 1-10: Users
-- Assumed PostgreSQL columns: users(id, name, email, created_at).

-- 1. List all users
SELECT * FROM users;

-- 2. Show the 10 newest users
SELECT * FROM users ORDER BY created_at DESC LIMIT 10;

-- 3. Search users by name
SELECT * FROM users WHERE name ILIKE '%andi%';

-- 4. Find users without an email address
SELECT * FROM users WHERE email IS NULL OR TRIM(email) = '';

-- 5. Find duplicate email addresses
SELECT email, COUNT(*) AS user_count
FROM users
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- 6. Count all users
SELECT COUNT(*) AS total_users FROM users;

-- 7. Count user registrations by day
SELECT created_at::date AS signup_day, COUNT(*) AS user_count
FROM users
GROUP BY signup_day
ORDER BY signup_day;

-- 8. Count user registrations by month
SELECT DATE_TRUNC('month', created_at) AS signup_month, COUNT(*) AS user_count
FROM users
GROUP BY signup_month
ORDER BY signup_month;

-- 9. Find users registered in the last 30 days
SELECT *
FROM users
WHERE created_at >= CURRENT_DATE - INTERVAL '30 days'
ORDER BY created_at DESC;

-- 10. Show each email domain and its user count
SELECT SPLIT_PART(email, '@', 2) AS email_domain, COUNT(*) AS user_count
FROM users
WHERE email LIKE '%@%'
GROUP BY email_domain
ORDER BY user_count DESC;
