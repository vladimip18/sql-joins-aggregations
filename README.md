# SQL JOINs and Aggregations

A standalone PostgreSQL practice project for the course exercises on joins, grouping, and aggregate functions. It uses only SQL and the course database; no Python runtime or third-party libraries are needed.

## Files

- `setup.sql` adds one user and one product that have no orders so the anti-join exercises have a guaranteed example. It is safe to run repeatedly.
- `exercises.sql` contains the nine SELECT queries and comments describing each task.
- `.gitignore` excludes common editor and operating-system files.

## Expected database schema

Use the course database from the earlier lessons:

- `users`: `id`, `email`, `hashed_password`, `full_name`, `role`, `created_at`
- `products`: `id`, `name`, `category`, `description`, `price`, `stock`, `created_at`
- `orders`: `id`, `user_id`, `product_id`, `quantity`, `status`, `created_at`

The setup file assumes `users.email` has a unique constraint, as required by its `ON CONFLICT (email)` clause. The product insert checks for the name before inserting.

## Run in DBeaver

1. Connect to the course PostgreSQL database.
2. Open `setup.sql` and execute it once. It only adds the sample rows described above.
3. Open `exercises.sql` and run each SELECT separately.

## Run with psql

If the course database container is stopped, start it:

```bash
docker start pg
```

With a local `psql` client:

```bash
psql -h localhost -U postgres -d postgres -f setup.sql
psql -h localhost -U postgres -d postgres -f exercises.sql
```

From Windows PowerShell when PostgreSQL is in the `pg` container:

```powershell
Get-Content -Raw .\setup.sql | docker exec -i pg psql -U postgres -d postgres
Get-Content -Raw .\exercises.sql | docker exec -i pg psql -U postgres -d postgres
```

The SELECTs include all order statuses, including cancelled orders, because the exercises ask about current rows and all orders without a status filter.
