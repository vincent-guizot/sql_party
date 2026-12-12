-- Count threads per category, including categories with no threads.
SELECT c.slug,
       c.name,
       COUNT(t.id) AS thread_count
FROM forum.categories AS c
LEFT JOIN forum.threads AS t ON t.category_id = c.id
GROUP BY c.id, c.slug, c.name
ORDER BY thread_count DESC, c.name;

-- Summarize each user's authored threads and replies.
WITH thread_counts AS (
    SELECT author_id, COUNT(*) AS thread_count
    FROM forum.threads
    GROUP BY author_id
),
reply_counts AS (
    SELECT author_id, COUNT(*) AS reply_count
    FROM forum.posts
    GROUP BY author_id
)
SELECT u.username,
       u.display_name,
       COALESCE(tc.thread_count, 0) AS thread_count,
       COALESCE(rc.reply_count, 0) AS reply_count
FROM forum.users AS u
LEFT JOIN thread_counts AS tc ON tc.author_id = u.id
LEFT JOIN reply_counts AS rc ON rc.author_id = u.id
ORDER BY thread_count DESC, reply_count DESC, u.username;

-- Find the latest activity time for each thread.
SELECT t.slug,
       t.title,
       GREATEST(t.created_at, COALESCE(MAX(p.created_at), t.created_at))
           AS latest_activity
FROM forum.threads AS t
LEFT JOIN forum.posts AS p ON p.thread_id = t.id
GROUP BY t.id, t.slug, t.title, t.created_at
ORDER BY latest_activity DESC, t.slug;
