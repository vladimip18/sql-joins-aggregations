-- PostgreSQL practice: JOINs and aggregates
-- Schema:
-- users(id, email, hashed_password, full_name, role, created_at)
-- products(id, name, category, description, price, stock, created_at)
-- orders(id, user_id, product_id, quantity, status, created_at)
-- Run each SELECT separately in DBeaver, or execute this file with psql.

-- 1. Who ordered what
SELECT o.id AS order_id,
       u.email,
       p.name AS product_name,
       o.quantity
FROM orders AS o
JOIN users AS u ON u.id = o.user_id
JOIN products AS p ON p.id = o.product_id;

-- 2. Orders sorted by calendar day, earliest first
SELECT o.id AS order_id,
       u.email,
       p.name AS product_name,
       o.quantity,
       o.created_at::date AS order_date
FROM orders AS o
JOIN users AS u ON u.id = o.user_id
JOIN products AS p ON p.id = o.product_id
ORDER BY order_date ASC, o.id ASC;

-- 3. Users who have never placed an order
SELECT u.email
FROM users AS u
LEFT JOIN orders AS o ON o.user_id = u.id
WHERE o.id IS NULL;

-- 4. Order counts by status, most common first
SELECT status,
       COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC, status ASC;

-- 5. Revenue by product category, including categories with no orders
SELECT p.category,
       COALESCE(SUM(p.price * o.quantity), 0) AS revenue
FROM products AS p
LEFT JOIN orders AS o ON o.product_id = p.id
GROUP BY p.category
ORDER BY revenue DESC, p.category ASC;

-- 6. Top five buyers by total quantity ordered, regardless of status
SELECT u.email,
       SUM(o.quantity) AS total_quantity
FROM users AS u
JOIN orders AS o ON o.user_id = u.id
GROUP BY u.id, u.email
ORDER BY total_quantity DESC, u.email ASC
LIMIT 5;

-- 7. Categories whose average price is above the catalog-wide average
SELECT category,
       AVG(price) AS average_category_price
FROM products
GROUP BY category
HAVING AVG(price) > (SELECT AVG(price) FROM products)
ORDER BY average_category_price DESC, category ASC;

-- 8. Frequent buyers with more than 40 orders, regardless of status
SELECT u.email,
       COUNT(o.id) AS order_count
FROM users AS u
JOIN orders AS o ON o.user_id = u.id
GROUP BY u.id, u.email
HAVING COUNT(o.id) > 40
ORDER BY order_count DESC, u.email ASC;

-- 9. Products that have never appeared in any order
SELECT p.name
FROM products AS p
LEFT JOIN orders AS o ON o.product_id = p.id
WHERE o.id IS NULL;
