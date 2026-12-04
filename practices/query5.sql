

# customers table
CREATE TABLE customers(
    id integer,
    f_name varchar(20) not NULL,
    l_name varchar(20),
    contact VARCHAR(12),
    order_id INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(id)
)



# inserting vals
INSERT INTO customers (ID, F_NAME, L_NAME, CONTACT, ORDER_ID) VALUES
(1, 'Aiden', 'Brooks', '5551000001', 1),
(2, 'Sofia',null, '5551000002', 2),
(3, 'Mason', 'Price', '5551000003', 3),
(4, 'Nora', 'Bell', '5551000004', 4),
(5, 'Aiden', 'Brooks', '5551000005', 5),
(6, 'Leo',null, '5551000006', 6),
(7, 'Ivy', 'Cooper', '5551000007', 7),
(8, 'Mila', 'Bailey', '5551000008', 8),
(9, 'Theo', 'Rivera', '5551000009', 9),
(10, 'Sofia', 'Reed', '5551000010', 10),
(11, 'Aria', 'Cox', '5551000011', 11),
(12, 'Ezra', 'Howard', '5551000012', 12),
(13, 'Luna', 'Gray', '5551000013', 13),
(14, 'Kai', 'James', '5551000014', 14),
(15, 'Mila', 'Bailey', '5551000015', 15),
(16, 'Finn','balor', '5551000016', 16),
(17, 'Ruby', 'Brooks', '5551000017', 17),
(18, 'Theo', 'Rivera', '5551000018', 18),
(19, 'Jude', 'Sanders', '5551000019', 19),
(20, 'Aiden',null, '5551000001', 20),
(21, 'Mason', 'Price', '5551000003', 21),
(22, 'Leo',null, '5551000006', 22),
(23, 'Mila', 'Bailey', '5551000015', 23),
(24, 'Ezra', 'Howard', '5551000012', 24),
(25, 'Leo',null, '5551000006', 25),
(26, 'Mila', 'Bailey', '5551000015', 26),
(27, 'Mila', 'Bailey', '5551000015', 27),
(28, 'Ivy', 'Cooper', '5551000007', 28),
(29, 'Finn',null, '5551000016', 29),
(30, 'Aiden',null, '5551000001', 30);


SELECT * FROM customers;