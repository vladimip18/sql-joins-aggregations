-- Idempotent sample rows for the LEFT JOIN / anti-join exercises.
-- These statements are safe to run repeatedly.

INSERT INTO users (email, hashed_password, full_name, role)
VALUES ('never_ordered@example.com', 'not-a-real-hash', 'No Orders Yet', 'member')
ON CONFLICT (email) DO NOTHING;

INSERT INTO products (name, category, price, stock)
SELECT 'Unreleased Prototype', 'Electronics', 999.99, 0
WHERE NOT EXISTS (
    SELECT 1
    FROM products
    WHERE name = 'Unreleased Prototype'
);
