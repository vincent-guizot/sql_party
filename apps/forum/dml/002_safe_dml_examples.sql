BEGIN;

INSERT INTO forum.users (username, display_name, email)
VALUES ('dml-sample-user', 'DML Sample User', 'dml-sample@example.test');

INSERT INTO forum.threads (slug, title, body, category_id, author_id)
SELECT 'dml-sample-thread',
       'Sample thread before update',
       'This thread exists only to demonstrate scoped data changes.',
       c.id,
       u.id
FROM forum.categories AS c
CROSS JOIN forum.users AS u
WHERE c.slug = 'general'
  AND u.username = 'dml-sample-user';

INSERT INTO forum.posts (thread_id, author_id, body)
SELECT t.id, u.id, 'This reply exists only to demonstrate a scoped delete.'
FROM forum.threads AS t
CROSS JOIN forum.users AS u
WHERE t.slug = 'dml-sample-thread'
  AND u.username = 'dml-sample-user';

UPDATE forum.threads
SET title = 'Sample thread after update',
    updated_at = now()
WHERE slug = 'dml-sample-thread'
  AND author_id = (
      SELECT id
      FROM forum.users
      WHERE username = 'dml-sample-user'
  );

DELETE FROM forum.posts
WHERE body = 'This reply exists only to demonstrate a scoped delete.'
  AND thread_id = (
      SELECT id
      FROM forum.threads
      WHERE slug = 'dml-sample-thread'
  )
  AND author_id = (
      SELECT id
      FROM forum.users
      WHERE username = 'dml-sample-user'
  );

DELETE FROM forum.threads
WHERE slug = 'dml-sample-thread'
  AND author_id = (
      SELECT id
      FROM forum.users
      WHERE username = 'dml-sample-user'
  );

DELETE FROM forum.users
WHERE username = 'dml-sample-user';

COMMIT;
