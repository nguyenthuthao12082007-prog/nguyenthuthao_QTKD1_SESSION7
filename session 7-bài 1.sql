CREATE database Hanghoa;
use Hanghoa;
CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
   product_list VARCHAR(100),
    product_price INT,
    product_quantity INT
);

INSERT INTO product ( product_id, product_name, product_list, product_price, product_quantity)
VALUES
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

SELECT * FROM product
WHERE product_price BETWEEN 20000000 AND 30000000;

SELECT * FROM product
WHERE product_name LIKE '%Laptop%';

SELECT COUNT(*) AS so_luong_phu_kien FROM product
WHERE product_list = 'Phụ kiện';

SELECT * FROM product
ORDER BY product_price DESC
LIMIT 3;