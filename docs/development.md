# Development

## SQL conventions

- The examples use PostgreSQL syntax.
- Query files are grouped by topic and numbered consecutively from 1 to 50.
- Keep each file's ten-query range and the five-file split intact.
- The existing numbered query set assumes the columns listed in its file
  headers; the repository does not include a schema or seed data for that set.

## Running queries

Use `psql` with a PostgreSQL database whose schema matches the assumptions in
the selected file, for example:

```sh
psql -d "$DATABASE_URL" -f sql/01_users.sql
```

The examples under `sql/` are `SELECT` queries. Check the target schema before
running them; a successful connection does not guarantee that the assumed
tables or columns exist.

The forum project under `apps/forum/` includes its own DDL, DML, and Node.js
database client. Follow its [README](../apps/forum/README.md) to create the
`forum` schema, load sample data, run scoped DML examples, and use the CLI.
Run the DML example script only against a development or disposable database.