INSERT INTO shops VALUES
(1, 'Bean Street Arbat',     'Arbat',      '2023-03-01'),
(2, 'Bean Street Kitay-Gorod','Kitay-Gorod','2024-06-15'),
(3, 'Bean Street Sokol',     'Sokol',      '2025-09-10');

INSERT INTO baristas VALUES
(1, 1, 'Anna Petrova',    '2023-03-01', 450.00),
(2, 1, 'Ivan Smirnov',    '2024-01-20', 400.00),
(3, 2, 'Olga Ivanova',    '2024-06-15', 420.00),
(4, 2, 'Pavel Kuznetsov', '2025-02-01', 380.00),
(5, 3, 'Maria Sokolova',  '2025-09-10', 400.00),
(6, 3, 'Dmitry Orlov',    '2026-11-01', 350.00);

INSERT INTO customers VALUES
(1, 'Soomin Kim',     'soomin@example.com', '2025-09-05'),
(2, 'Alexei Volkov',  'alexei@example.com', '2024-02-11'),
(3, 'Elena Morozova', 'elena@example.com',  '2025-01-30'),
(4, 'Nikita Popov',   'nikita@example.com', '2026-03-14'),
(5, 'Daria Lebedeva', 'daria@example.com',  '2026-07-02'),
(6, 'Sergey Kozlov',  'sergey@example.com', '2026-10-20'),
(7, 'Irina Novikova', 'irina@example.com',  '2026-12-01'),
(8, 'Timur Fedorov',  'timur@example.com',  '2026-12-05');

INSERT INTO loyalty_cards VALUES
(1, 1, 'Gold',   820),
(2, 2, 'Gold',   1240),
(3, 3, 'Silver', 310),
(4, 4, 'Silver', 150),
(5, 5, 'Silver', 90),
(6, 7, 'Silver', 0);

INSERT INTO categories VALUES
(1, 'Coffee'),
(2, 'Tea'),
(3, 'Bakery'),
(4, 'Desserts');

INSERT INTO products VALUES
(1,  1, 'Espresso',          150.00),
(2,  1, 'Cappuccino',        250.00),
(3,  1, 'Latte',             270.00),
(4,  1, 'Raf',               320.00),
(5,  2, 'Green Tea',         200.00),
(6,  2, 'Matcha Latte',      340.00),
(7,  3, 'Croissant',         180.00),
(8,  3, 'Cinnamon Roll',     210.00),
(9,  4, 'Cheesecake',        350.00),
(10, 4, 'Honey Cake',        330.00);

INSERT INTO orders VALUES
(1,  1,    1, 1, '2026-12-01 08:15'),
(2,  2,    1, 2, '2026-12-01 09:40'),
(3,  NULL, 2, 3, '2026-12-01 12:05'),
(4,  3,    2, 4, '2026-12-02 08:50'),
(5,  1,    3, 5, '2026-12-02 17:30'),
(6,  4,    3, 6, '2026-12-03 10:10'),
(7,  2,    2, 3, '2026-12-03 13:25'),
(8,  5,    1, 1, '2026-12-04 08:05'),
(9,  NULL, 3, 5, '2026-12-04 15:45'),
(10, 1,    1, 2, '2026-12-05 09:00'),
(11, 3,    2, 3, '2026-12-05 18:20'),
(12, 2,    1, 1, '2026-12-06 11:35'),
(13, 6,    3, 6, '2026-12-06 14:00'),
(14, 4,    2, 4, '2026-12-07 08:30'),
(15, 1,    1, 1, '2026-12-07 16:10');

INSERT INTO order_items VALUES
(1,  2, 1, 250.00), (1,  7, 1, 180.00),
(2,  1, 2, 150.00),
(3,  3, 1, 270.00), (3,  9, 1, 350.00),
(4,  5, 1, 200.00),
(5,  6, 2, 340.00), (5,  8, 1, 210.00),
(6,  2, 1, 250.00),
(7,  4, 1, 320.00), (7,  9, 1, 350.00),
(8,  3, 1, 270.00), (8,  7, 2, 180.00),
(9,  2, 3, 250.00),
(10, 6, 1, 340.00),
(11, 3, 2, 270.00), (11, 8, 2, 210.00),
(12, 4, 1, 320.00), (12, 7, 1, 180.00),
(13, 1, 1, 150.00),
(14, 2, 2, 250.00), (14, 9, 1, 350.00),
(15, 6, 1, 340.00), (15, 9, 1, 350.00);
