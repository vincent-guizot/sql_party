BEGIN;

INSERT INTO forum.users (username, display_name, email)
VALUES
    ('mira', 'Mira Putri', 'mira@example.test'),
    ('rafi', 'Rafi Nugraha', 'rafi@example.test'),
    ('sari', 'Sari Utami', 'sari@example.test')
ON CONFLICT (username) DO NOTHING;

INSERT INTO forum.categories (slug, name)
VALUES
    ('general', 'General Discussion'),
    ('sql', 'SQL and Databases'),
    ('community', 'Community')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO forum.threads (slug, title, body, category_id, author_id)
SELECT 'welcome-to-the-forum',
       'Welcome to the forum',
       'Introduce yourself and share what you would like to discuss.',
       c.id,
       u.id
FROM forum.categories AS c
CROSS JOIN forum.users AS u
WHERE c.slug = 'general'
  AND u.username = 'mira'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO forum.threads (slug, title, body, category_id, author_id)
SELECT 'postgresql-first-steps',
       'Where should I start with PostgreSQL?',
       'I am learning SQL and would appreciate a few practical starting points.',
       c.id,
       u.id
FROM forum.categories AS c
CROSS JOIN forum.users AS u
WHERE c.slug = 'sql'
  AND u.username = 'rafi'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO forum.threads (slug, title, body, category_id, author_id)
SELECT 'writing-clear-questions',
       'How can I write a clear technical question?',
       'What details make a question easier for the community to answer?',
       c.id,
       u.id
FROM forum.categories AS c
CROSS JOIN forum.users AS u
WHERE c.slug = 'community'
  AND u.username = 'sari'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO forum.posts (thread_id, author_id, body)
SELECT t.id, u.id, 'Start with the official documentation and try each example.'
FROM forum.threads AS t
CROSS JOIN forum.users AS u
WHERE t.slug = 'postgresql-first-steps'
  AND u.username = 'mira'
  AND NOT EXISTS (
      SELECT 1
      FROM forum.posts AS p
      WHERE p.thread_id = t.id
        AND p.author_id = u.id
        AND p.body = 'Start with the official documentation and try each example.'
  );

INSERT INTO forum.posts (thread_id, author_id, body)
SELECT t.id, u.id, 'Include the database version, expected result, and a small example.'
FROM forum.threads AS t
CROSS JOIN forum.users AS u
WHERE t.slug = 'writing-clear-questions'
  AND u.username = 'rafi'
  AND NOT EXISTS (
      SELECT 1
      FROM forum.posts AS p
      WHERE p.thread_id = t.id
        AND p.author_id = u.id
        AND p.body = 'Include the database version, expected result, and a small example.'
  );

COMMIT;
