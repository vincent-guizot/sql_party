# Forum SQL Project

A PostgreSQL-only forum database example. The `forum` schema keeps these
tables separate from the repository's existing query examples.

## Core model

- `users` author threads and replies.
- `categories` organize threads.
- `threads` store a topic's title and opening body.
- `posts` store replies to a thread.

This example intentionally omits authentication, nested replies, tags,
reactions, and moderation.

## Files and execution order

Run these scripts against a development or disposable database, not a
production database. Set `DATABASE_URL` to a PostgreSQL connection string:

```sh
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/forum/ddl/001_create_forum.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/forum/dml/001_seed_data.sql
```

The seed script can be rerun without duplicating its sample rows. To see
scoped `INSERT`, `UPDATE`, and `DELETE` examples, run the following after
seeding. It creates and then removes its own demonstration records inside a
transaction:

```sh
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/forum/dml/002_safe_dml_examples.sql
```

Query examples are grouped by use case:

- `queries/01_threads.sql` — topic listing, details, category filtering, and
  search.
- `queries/02_replies.sql` — replies by thread or author, and reply counts.
- `queries/03_activity_summaries.sql` — category and user activity summaries.

Each query file can be run with `psql "$DATABASE_URL" -f <path>`.
