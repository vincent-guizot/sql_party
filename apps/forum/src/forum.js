import { pool } from './database.js';

const MAX_PAGE_SIZE = 100;

export async function listRecentThreads(limit = 20) {
  if (!Number.isInteger(limit) || limit < 1 || limit > MAX_PAGE_SIZE) {
    throw new RangeError(`limit must be an integer between 1 and ${MAX_PAGE_SIZE}.`);
  }

  const { rows } = await pool.query(
    `SELECT t.slug,
            t.title,
            c.name AS category,
            u.display_name AS author,
            t.created_at
     FROM forum.threads AS t
     JOIN forum.categories AS c ON c.id = t.category_id
     JOIN forum.users AS u ON u.id = t.author_id
     ORDER BY t.created_at DESC, t.id DESC
     LIMIT $1`,
    [limit],
  );

  return rows;
}

export async function getThreadBySlug(slug) {
  if (typeof slug !== 'string' || slug.trim().length === 0) {
    throw new TypeError('slug must be a non-empty string.');
  }

  const { rows } = await pool.query(
    `SELECT t.slug,
            t.title,
            t.body,
            c.name AS category,
            thread_author.display_name AS author,
            t.created_at,
            COALESCE(
              json_agg(
                json_build_object(
                  'id', p.id,
                  'author', reply_author.display_name,
                  'body', p.body,
                  'createdAt', p.created_at
                )
                ORDER BY p.created_at, p.id
              ) FILTER (WHERE p.id IS NOT NULL),
              '[]'::json
            ) AS replies
     FROM forum.threads AS t
     JOIN forum.categories AS c ON c.id = t.category_id
     JOIN forum.users AS thread_author ON thread_author.id = t.author_id
     LEFT JOIN forum.posts AS p ON p.thread_id = t.id
     LEFT JOIN forum.users AS reply_author ON reply_author.id = p.author_id
     WHERE t.slug = $1
     GROUP BY t.id, c.name, thread_author.display_name`,
    [slug.trim()],
  );

  return rows[0] ?? null;
}