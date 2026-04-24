CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories(
category_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Products(
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(255) NOT NULL UNIQUE,
price DECIMAL(18, 2) ,
stock INT,
category_id INT ,
constraint FOREIGN KEY(category_id) references Categories(category_id)
);


INSERT INTO categories ( category_name )
VALUES ('Điện tử');
INSERT INTO categories ( category_name )
VALUES ('Thời Trang');




insert INTO Products
VALUES ( NULL, 'IPHONE 15', 25000000, 10, 1);
insert INTO Products
VALUES ( NULL, 'SAMSUNG S23', 20000000, 10, 1);
insert INTO Products
VALUES ( NULL, 'Áo Sơ Mi Nam', 500000, 50, 2);
insert INTO Products
VALUES ( NULL, 'Giày THể Thao', 120000, 20, 2);

UPDATE Products
SET price = '26000000'
WHERE product_id = 2;


DELETE FROM products
WHERE product_id = 4;


SELECT c.*FROM products c;

