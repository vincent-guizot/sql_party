-- Show replies to a thread in chronological order.
SELECT p.id,
       u.display_name AS author,
       p.body,
       p.created_at
FROM forum.posts AS p
JOIN forum.threads AS t ON t.id = p.thread_id
JOIN forum.users AS u ON u.id = p.author_id
WHERE t.slug = 'postgresql-first-steps'
ORDER BY p.created_at, p.id;

-- List replies written by one user.
SELECT t.slug AS thread,
       t.title,
       p.body,
       p.created_at
FROM forum.posts AS p
JOIN forum.threads AS t ON t.id = p.thread_id
JOIN forum.users AS u ON u.id = p.author_id
WHERE u.username = 'mira'
ORDER BY p.created_at DESC, p.id DESC;

-- Count replies per thread, including threads with no replies.
SELECT t.slug,
       t.title,
       COUNT(p.id) AS reply_count
FROM forum.threads AS t
LEFT JOIN forum.posts AS p ON p.thread_id = t.id
GROUP BY t.id, t.slug, t.title
ORDER BY reply_count DESC, t.slug;
