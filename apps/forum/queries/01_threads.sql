-- List recent threads with their category and author.
SELECT t.slug,
       t.title,
       c.name AS category,
       u.display_name AS author,
       t.created_at
FROM forum.threads AS t
JOIN forum.categories AS c ON c.id = t.category_id
JOIN forum.users AS u ON u.id = t.author_id
ORDER BY t.created_at DESC, t.id DESC;

-- Show one thread by its stable slug.
SELECT t.slug,
       t.title,
       t.body,
       c.name AS category,
       u.display_name AS author,
       t.created_at,
       t.updated_at
FROM forum.threads AS t
JOIN forum.categories AS c ON c.id = t.category_id
JOIN forum.users AS u ON u.id = t.author_id
WHERE t.slug = 'welcome-to-the-forum';

-- List threads in one category.
SELECT t.slug, t.title, u.display_name AS author, t.created_at
FROM forum.threads AS t
JOIN forum.categories AS c ON c.id = t.category_id
JOIN forum.users AS u ON u.id = t.author_id
WHERE c.slug = 'sql'
ORDER BY t.created_at DESC, t.id DESC;

-- Search thread titles and opening posts.
SELECT t.slug, t.title, t.body
FROM forum.threads AS t
WHERE t.title ILIKE '%postgres%'
   OR t.body ILIKE '%postgres%'
ORDER BY t.created_at DESC;
