DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    unit_cost REAL NOT NULL CHECK (unit_cost > 0),
    sale_price REAL NOT NULL CHECK (sale_price > unit_cost)
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    sale_month TEXT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Ornek kafe menu urunleri (TL cinsinden birim maliyet ve satis fiyati)
INSERT INTO products (product_id, name, category, unit_cost, sale_price) VALUES
(1, 'Espresso', 'Coffee', 18.0, 85.0),
(2, 'Cafe Latte', 'Coffee', 34.0, 130.0),
(3, 'V60 Pour Over', 'Specialty Coffee', 42.0, 175.0),
(4, 'Iced Americano', 'Cold Coffee', 24.0, 120.0),
(5, 'Cold Brew', 'Cold Coffee', 30.0, 145.0),
(6, 'San Sebastian Cheesecake', 'Dessert', 95.0, 210.0),
(7, 'Tereyagli Kruvasan', 'Bakery', 58.0, 125.0),
(8, 'Signature Citrus Mocktail', 'Cold Beverage', 38.0, 165.0),
(9, 'Filtre Kahve', 'Coffee', 20.0, 100.0),
(10, 'Matcha Latte', 'Specialty Beverage', 62.0, 150.0);

-- 2026-11 donemi ornek satis adetleri
INSERT INTO sales (product_id, quantity, sale_month) VALUES
(1, 210, '2026-11'),
(2, 420, '2026-11'),
(3, 95,  '2026-11'),
(4, 380, '2026-11'),
(5, 110, '2026-11'),
(6, 260, '2026-11'),
(7, 310, '2026-11'),
(8, 85,  '2026-11'),
(9, 290, '2026-11'),
(10, 65, '2026-11');
