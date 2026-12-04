
use learnDB;

### Creating Products table

CREATE TABLE PRODUCTS(
    ID INTEGER PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(50) NOT NULL,
    DESCRIPTION TEXT,
    CATEGORY VARCHAR(20) NOT NULL CHECK (category in ('Food','Electronics','Other')),
    PRICE INT NOT NULL
);


INSERT INTO products (ID, NAME, DESCRIPTION, CATEGORY, PRICE) VALUES
(1, 'Coffee', 'Ground medium-roast coffee', 'Food', 12),
(2, 'Tea', 'Black tea bags, box of 20', 'Food', 8),
(3, 'Notebook', 'Ruled paper notebook', 'Other', 5),
(4, 'Headphones', 'Wired over-ear headphones', 'Electronics', 45),
(5, 'Coffee', 'Whole-bean dark roast coffee', 'Food', 14),
(6, 'Mouse', 'Wireless optical mouse', 'Electronics', 25),
(7, 'Water Bottle', 'Reusable steel bottle', 'Other', 18),
(8, 'Keyboard', 'Compact wired keyboard', 'Electronics', 35),
(9, 'Tea', NULL, 'Food', 8),
(10, 'USB Cable', 'One-meter USB-C cable', 'Electronics', 10),
(11, 'Granola', 'Oat and honey snack bar pack', 'Food', 16),
(12, 'Desk Lamp', 'LED adjustable desk lamp', 'Electronics', 32),
(13, 'Mug', 'Ceramic mug, 300 ml', 'Other', 9),
(14, 'Coffee', 'Instant coffee jar', 'Food', 12),
(15, 'Charger', 'USB wall charger', 'Electronics', 20),
(16, 'Tote Bag', 'Reusable cotton shopping bag', 'Other', 7),
(17, 'Headphones', NULL, 'Electronics', 45),
(18, 'Pasta', 'Durum wheat pasta, 500 g', 'Food', 4),
(19, 'Notebook', 'Hard-cover ruled notebook', 'Other', 11),
(20, 'Mouse', 'Ergonomic wireless mouse', 'Electronics', 30),
(21, 'Juice', 'Orange juice, one liter', 'Food', 6),
(22, 'Monitor', '24-inch office monitor', 'Electronics', 160),
(23, 'Pen Set', 'Pack of five blue pens', 'Other', 6),
(24, 'Tea', 'Green tea bags, box of 20', 'Food', 8),
(25, 'Speaker', 'Portable Bluetooth speaker', 'Electronics', 55),
(26, 'Snack Mix', NULL, 'Food', 10),
(27, 'Backpack', 'Everyday laptop backpack', 'Other', 48),
(28, 'Keyboard', 'Wireless full-size keyboard', 'Electronics', 35),
(29, 'Olive Oil', 'Extra virgin olive oil, 500 ml', 'Food', 19),
(30, 'Phone Stand', 'Adjustable desktop phone stand', 'Other', 13);






SELECT CATEGORY,sum(PRICE) as total_price
from product
GROUP BY CATEGORY;  


SELECT 
    *,
    ROW_NUMBER() OVER (ORDER BY `PRICE`) AS RANKING
FROM product;

SELECT * FROM products;

