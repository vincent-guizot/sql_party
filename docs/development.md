# Development

## SQL conventions

- The examples use PostgreSQL syntax.
- Query files are grouped by topic and numbered consecutively from 1 to 50.
- Keep each file's ten-query range and the five-file split intact.
- Queries assume the columns listed in the SQL file headers; this repository
  does not include database schema or seed data.

## Running queries

Use `psql` with a PostgreSQL database whose schema matches the assumptions in
the selected file, for example:

```sh
psql -d "$DATABASE_URL" -f sql/01_users.sql
```

All current examples are `SELECT` queries. Check the target schema before
running them; a successful connection does not guarantee that the assumed
tables or columns exist.