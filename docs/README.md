# SQL Party

This repository contains PostgreSQL query examples for users, products, and
categories, plus a dedicated forum database project.

## Query files

- `01_users.sql` - user searches, registration dates, and email summaries
- `02_products.sql` - product listings, price summaries, and inventory
- `03_categories.sql` - category and product summaries
- `04_user_product_queries.sql` - queries joining users, products, and categories
- `05_advanced_product_queries.sql` - subqueries, aggregates, and window functions

The existing query examples assume the columns described at the top of each
file. No schema for those examples is included in this repository, so verify
the assumptions before running them against a database.

## Forum project

[`apps/forum/`](../apps/forum/README.md) contains a separate PostgreSQL schema,
seed data, scoped DML examples, forum queries, and a Node.js CLI that reads
threads from the database. Its scripts use the `forum` schema and do not change
the existing examples in `sql/`.