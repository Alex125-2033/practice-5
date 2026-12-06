
CREATE TABLE IF NOT EXISTS products (
    product_id     INTEGER       PRIMARY KEY,
    sku            VARCHAR(30)   UNIQUE NOT NULL,
    product_name   VARCHAR(150)  NOT NULL,
    category       VARCHAR(80),
    price          NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER       NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active      BOOLEAN       NOT NULL DEFAULT true,
    created_at     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER      PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    city        VARCHAR(80)
);

INSERT INTO products (product_id, sku, product_name, category, price, stock_quantity, is_active)
VALUES
    (1, 'NB-001', 'Ноутбук Basic', 'Ноутбуки', 54990, 12, true),
    (2, 'MN-001', 'Монитор 27', 'Мониторы', 24990, 8, true),
    (3, 'KB-001', 'Клавиатура', 'Аксессуары', 3990, 35, true),
    (4, 'MS-001', 'Мышь', 'Аксессуары', 1990, 50, true),
    (5, 'SSD-1T', 'SSD 1 TB', 'Накопители', 8990, 18, true),
    (6, 'NB-002', 'Ноутбук Pro', 'Ноутбуки', 89990, 6, true),
    (7, 'MN-002', 'Монитор 24', 'Мониторы', 14990, 15, true),
    (8, 'SSD-512', 'SSD 512 GB', 'Накопители', 5490, 30, true),
    (9, 'HDD-2T', 'HDD 2 TB', 'Накопители', 6290, 22, true),
    (10, 'WC-001', 'Веб-камера', 'Аксессуары', 4590, 20, true),
    (11, 'PH-001', 'Смартфон Lite', 'Смартфоны', 19990, 25, true),
    (12, 'PH-002', 'Смартфон Max', 'Смартфоны', 74990, 10, true),
    (13, 'PH-003', 'Смартфон Mini', 'Смартфоны', 29990, 14, true),
    (14, 'HP-001', 'Наушники Studio', 'Аксессуары', 7990, 40, true),
    (15, 'MN-003', 'Монитор 32 4K', 'Мониторы', 39990, 5, true),
    (16, 'SSD-2T', 'SSD 2 TB', 'Накопители', 15990, 9, true),
    (17, 'NB-003', 'Ноутбук Air', 'Ноутбуки', 69990, 7, true),
    (18, 'CB-001', 'Кабель USB-C', 'Аксессуары', 590, 120, true),
    (19, 'SP-001', 'Колонки 2.0', 'Аксессуары', 2990, 28, true),
    (20, 'PH-004', 'Смартфон Pro', 'Смартфоны', 99990, 4, true),
    (21, 'NB-004', 'Ноутбук Gaming', 'Ноутбуки', 129990, 3, true),
    (22, 'TB-001', 'Планшет 10', 'Планшеты', 24990, 11, true),
    (23, 'TB-002', 'Планшет Pro', 'Планшеты', 54990, 0, true),
    (24, 'PR-001', 'Принтер лазерный', NULL, 15990, 6, true),
    (25, 'RT-001', 'Роутер Wi-Fi 6', NULL, 6990, 17, true),
    (26, 'UPS-001', 'ИБП 650VA', NULL, 5490, 9, true),
    (27, 'MS-002', 'Мышь игровая', 'Аксессуары', 3490, 0, true),
    (28, 'KB-002', 'Клавиатура механическая', 'Аксессуары', 6990, 14, false),
    (29, 'HDD-4T', 'HDD 4 TB', 'Накопители', 9990, 0, false),
    (30, 'MN-004', 'Монитор 34', 'Мониторы', 44990, 4, true)
ON CONFLICT DO NOTHING;

INSERT INTO customers (customer_id, full_name, city)
VALUES
    (1, 'Иван Петров', 'Москва'),
    (2, 'Анна Смирнова', 'Санкт-Петербург'),
    (3, 'Олег Кузнецов', 'Казань'),
    (4, 'Мария Иванова', 'Москва'),
    (5, 'Дмитрий Соколов', 'Новосибирск'),
    (6, 'Елена Попова', 'Санкт-Петербург'),
    (7, 'Сергей Лебедев', 'Екатеринбург'),
    (8, 'Ольга Новикова', 'Казань'),
    (9, 'Андрей Морозов', 'Москва'),
    (10, 'Татьяна Волкова', 'Новосибирск'),
    (11, 'Павел Зайцев', 'Екатеринбург'),
    (12, 'Наталья Орлова', 'Москва')
ON CONFLICT DO NOTHING;


DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;


CREATE TABLE orders (
    order_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER     NOT NULL,
    order_date  TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      VARCHAR(30) NOT NULL DEFAULT 'new',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE order_items (
    order_item_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id      BIGINT        NOT NULL REFERENCES orders(order_id),
    product_id    BIGINT        NOT NULL REFERENCES products(product_id),
    quantity      INTEGER       NOT NULL CHECK (quantity > 0),
    unit_price    NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);


INSERT INTO orders (customer_id, order_date, status)
VALUES
    (1, '2026-01-10 10:15', 'paid'),
    (1, '2026-02-14 12:30', 'shipped'),
    (2, '2026-01-20 09:00', 'paid'),
    (3, '2026-03-05 16:45', 'cancelled'),
    (4, '2026-03-18 11:20', 'paid'),
    (4, '2026-04-02 14:10', 'paid'),
    (5, '2026-04-15 18:00', 'shipped'),
    (6, '2026-05-07 10:05', 'new'),
    (2, '2026-05-21 13:35', 'paid'),
    (7, '2026-06-11 15:50', 'paid'),
    (8, '2026-06-25 09:40', 'shipped'),
    (1, '2026-07-08 17:25', 'paid'),
    (9, '2026-08-03 12:00', 'cancelled'),
    (10, '2026-08-19 10:30', 'paid'),
    (4, '2026-09-09 19:15', 'paid'),
    (3, '2026-10-12 11:45', 'shipped');

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 54990.00),
    (1, 4, 2, 1990.00),
    (2, 3, 1, 3990.00),
    (2, 14, 1, 7990.00),
    (3, 5, 1, 8990.00),
    (3, 8, 2, 5490.00),
    (4, 6, 1, 89990.00),
    (5, 2, 1, 24990.00),
    (5, 3, 1, 3990.00),
    (5, 4, 1, 1990.00),
    (6, 11, 1, 19990.00),
    (6, 18, 3, 590.00),
    (7, 12, 1, 74990.00),
    (8, 7, 2, 14990.00),
    (9, 16, 1, 15990.00),
    (9, 10, 1, 4590.00),
    (10, 17, 1, 69990.00),
    (10, 19, 1, 2990.00),
    (11, 9, 1, 6290.00),
    (11, 5, 1, 8990.00),
    (12, 13, 1, 29990.00),
    (12, 14, 2, 7990.00),
    (13, 20, 1, 99990.00),
    (14, 15, 1, 39990.00),
    (14, 4, 2, 1990.00),
    (15, 21, 1, 129990.00),
    (15, 3, 1, 3990.00),
    (16, 22, 1, 24990.00),
    (16, 8, 1, 5490.00),
    (16, 18, 5, 590.00);


SELECT (SELECT COUNT(*) FROM customers)   AS customers_count,
       (SELECT COUNT(*) FROM products)    AS products_count,
       (SELECT COUNT(*) FROM orders)      AS orders_count,
       (SELECT COUNT(*) FROM order_items) AS items_count;


DO $$
BEGIN
    INSERT INTO orders (customer_id, status) VALUES (9999, 'new');
    RAISE NOTICE 'НЕОЖИДАННО: заказ несуществующего клиента создан';
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE '[FOREIGN KEY] сработал: %', SQLERRM;
END $$;


SELECT COUNT(*) AS orders_count_after_fk_test FROM orders;




.
SELECT o.order_id, o.order_date, o.status, c.full_name
FROM orders AS o
JOIN customers AS c
  ON c.customer_id = o.customer_id
ORDER BY o.order_id;


SELECT c.full_name, o.order_id, p.product_name,
       oi.quantity, oi.unit_price
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
JOIN products p     ON p.product_id  = oi.product_id
ORDER BY o.order_id, p.product_name;


SELECT c.customer_id, c.full_name,
       COUNT(o.order_id) AS orders_count,
       COUNT(*)          AS rows_after_join   -- для сравнения: у клиентов без заказов тут 1
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY orders_count DESC, c.full_name;


SELECT c.customer_id, c.full_name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;


SELECT p.product_id, p.product_name, p.category
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.product_id;


SELECT c.customer_id, c.full_name,
       COUNT(o.order_id) AS paid_orders
FROM customers c
LEFT JOIN orders o
       ON o.customer_id = c.customer_id
      AND o.status = 'paid'
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;


SELECT c.customer_id, c.full_name,
       COUNT(o.order_id) AS paid_orders
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'paid'
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;


SELECT
    (SELECT COUNT(*) FROM orders)                                         AS orders_rows,
    (SELECT COUNT(*) FROM orders o JOIN order_items oi
                       ON oi.order_id = o.order_id)                       AS orders_join_items_rows,
    (SELECT COUNT(*) FROM customers c LEFT JOIN orders o
                       ON o.customer_id = c.customer_id)                  AS customers_left_join_orders_rows,
    (SELECT COUNT(DISTINCT o.order_id) FROM orders o JOIN order_items oi
                       ON oi.order_id = o.order_id)                       AS distinct_orders_after_join;



SELECT o.order_id, o.status,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.status
ORDER BY order_total DESC;


SELECT c.customer_id, c.full_name,
       COUNT(DISTINCT o.order_id)                  AS orders_count,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
FROM customers c
LEFT JOIN orders o
       ON o.customer_id = c.customer_id
      AND o.status IN ('paid', 'shipped')
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY revenue DESC, c.full_name;


SELECT p.product_id, p.product_name,
       SUM(oi.quantity)                  AS units_sold,
       SUM(oi.quantity * oi.unit_price)  AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o       ON o.order_id    = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) >= 3
ORDER BY revenue DESC;


SELECT COALESCE(p.category, 'Без категории')  AS category_name,
       COUNT(DISTINCT o.order_id)             AS orders_count,
       SUM(oi.quantity)                       AS units,
       SUM(oi.quantity * oi.unit_price)       AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id   = o.order_id
JOIN products p     ON p.product_id  = oi.product_id
WHERE o.status IN ('paid', 'shipped')
  AND o.order_date >= TIMESTAMP '2026-03-01'
  AND o.order_date <  TIMESTAMP '2026-07-01'
GROUP BY p.category
ORDER BY revenue DESC;


SELECT c.city,
       COUNT(DISTINCT o.order_id)        AS orders_count,
       SUM(oi.quantity * oi.unit_price)  AS revenue
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY c.city
ORDER BY revenue DESC;


SELECT p.product_id, p.product_name, p.category,
       COALESCE(SUM(oi.quantity), 0)                    AS units_sold,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0)    AS revenue
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC, p.product_id;



SELECT o.order_id, p.product_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM orders o
JOIN order_items oi ON oi.order_id  = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.order_id = 5
ORDER BY oi.order_item_id;

SELECT SUM(quantity * unit_price) AS order_5_total   -- ожидаем 30970.00
FROM order_items
WHERE order_id = 5;


SELECT o.order_id, o.status, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.customer_id = 4
  AND o.status IN ('paid', 'shipped')
GROUP BY o.order_id, o.status
ORDER BY o.order_id;

