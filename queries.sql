-- Q1. Which 3 products bring the most money?
SELECT p.name AS product,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
INNER JOIN products p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY revenue DESC
LIMIT 3;

-- Q2. How many orders and how much money does each shop make?
SELECT s.name AS shop,
       COUNT(DISTINCT o.order_id) AS orders,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       ROUND(SUM(oi.quantity * oi.unit_price) * 1.0 / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM shops s
INNER JOIN orders o       ON o.shop_id = s.shop_id
INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY s.shop_id, s.name
ORDER BY revenue DESC;

-- Q3. How many orders has each customer made, including customers with no orders?
SELECT c.full_name AS customer,
       COALESCE(lc.level, 'No card') AS card_level,
       COUNT(o.order_id) AS orders
FROM customers c
LEFT JOIN loyalty_cards lc ON lc.customer_id = c.customer_id
LEFT JOIN orders o         ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, lc.level
ORDER BY orders DESC, customer;

-- Q4. Which products have never been sold?
SELECT p.name AS product,
       cat.name AS category,
       p.price
FROM order_items oi
RIGHT JOIN products p    ON p.product_id = oi.product_id
INNER JOIN categories cat ON cat.category_id = p.category_id
WHERE oi.order_id IS NULL
ORDER BY p.price DESC;

-- Q5. Which orders cost more than the average order? (subquery)
SELECT o.order_id,
       o.ordered_at,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.ordered_at
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(t.total)
    FROM (SELECT SUM(quantity * unit_price) AS total
          FROM order_items
          GROUP BY order_id) AS t
)
ORDER BY order_total DESC;

-- Q6. What is the cheapest, most expensive and average price in each category, counting only products over 200 RUB?
SELECT cat.name AS category,
       COUNT(*)     AS products,
       MIN(p.price) AS min_price,
       MAX(p.price) AS max_price,
       ROUND(AVG(p.price), 2) AS avg_price
FROM products p
INNER JOIN categories cat ON cat.category_id = p.category_id
WHERE p.price > 200
GROUP BY cat.category_id, cat.name
ORDER BY avg_price DESC, category;

-- Q7. Which barista served the most orders in the first week of December 2026?
SELECT b.full_name AS barista,
       s.name AS shop,
       COUNT(o.order_id) AS orders
FROM baristas b
INNER JOIN shops s ON s.shop_id = b.shop_id
LEFT JOIN orders o ON o.barista_id = b.barista_id
                  AND o.ordered_at BETWEEN '2026-12-01' AND '2026-12-07 23:59'
GROUP BY b.barista_id, b.full_name, s.name
ORDER BY orders DESC, barista
LIMIT 1;
