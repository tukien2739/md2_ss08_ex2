CREATE TABLE products(
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100) NOT NULL,
price INT NOT NULL,
category VARCHAR(100) NOT NULL
);
INSERT INTO products (product_id, product_name, price, category)
VALUES
    (1, 'Laptop Pro 15',      25000000, 'Electronics'),
    (2, 'Wireless Mouse',      350000,  'Electronics'),
    (3, 'Mechanical Keyboard', 900000,  'Electronics'),
    (4, 'Office Chair',       1800000,  'Furniture'),
    (5, 'Wooden Desk',        3200000,  'Furniture'),
    (6, 'Novel - Dune',        150000,  'Book'),
    (7, 'Novel - 1984',        120000,  'Book'),
    (8, 'Smartphone X',      18000000,  'Electronics'),
    (9, 'Bluetooth Speaker',   700000,  'Electronics'),
    (10,'Desk Lamp',           250000,  'Home');
DELIMITER //
CREATE PROCEDURE sp_get_products_by_category(IN p_category VARCHAR(100))
SELECT 
product_id,
product_name,
price,
category
FROM products
WHERE category = p_category;
END //
DELIMITER ;
CALL sp_get_products_by_category('Book');