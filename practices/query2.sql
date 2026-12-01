
use learnDB;

### Creating Products table

CREATE TABLE PRODUCT(
    ID SMALLINT PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(50) NOT NULL,
    DESCRIPTION TEXT,
    CATEGORY VARCHAR(20) NOT NULL,
    PRICE INT NOT NULL
);


INSERT INTO PRODUCT
    (NAME,DESCRIPTION,CATEGORY,PRICE)
VALUES
    ("Cola",'','drink',110),
    ('Cookies','','food',200),
    ('Chokolate','','food',200),
    ('Milk Shake','','drink',130),
    ('Soda Lite','','drink',110),
    ('Apple Yogurt','','food',110),
    ('Banana Milk Shake','','drink',90),
    ('Mixed Fruit Salad','','food',180),
    ('Mango Lassi','','drink',120),
    ('Fruit candy','','food',40);

INSERT INTO PRODUCT
    (NAME,DESCRIPTION,CATEGORY,PRICE)
VALUES
    ('Orange Juice','Freshly squeezed','drink',150),
    ('Green Tea',NULL,'drink',95),
    ('Granola Bar','Oats and honey','food',75),
    ('Lemonade',NULL,'drink',85),
    ('Cheese Crackers','Baked snack','food',125),
    ('Iced Coffee',NULL,'drink',175),
    ('Strawberry Smoothie','Made with strawberries','drink',160),
    ('Potato Chips',NULL,'food',60),
    ('Trail Mix','Nuts and dried fruit','food',140),
    ('Sparkling Water',NULL,'drink',55),
    ('Vanilla Pudding','Single serve cup','food',90),
    ('Ginger Ale',NULL,'drink',105),
    ('Peanut Butter Cookies','Pack of six','food',115),
    ('Mango Juice',NULL,'drink',135),
    ('Veggie Wrap','Chilled wrap','food',220),
    ('Hot Chocolate','','drink',145),
    ('Rice Cakes','Lightly salted','food',80),
    ('Apple Juice',NULL,'drink',100),
    ('Yogurt Parfait','Yogurt with fruit','food',190),
    ('Mineral Water',NULL,'drink',45);




SELECT CATEGORY,sum(PRICE) as total_price
from product
GROUP BY CATEGORY;  


SELECT 
    *,
    ROW_NUMBER() OVER (ORDER BY `PRICE`) AS RANKING
FROM product;

SELECT * FROM product;

