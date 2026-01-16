CREATE DATABASE Clothing_retailer;
USE Clothing_retailer;

CREATE TABLE Producers (
    producer_id INT PRIMARY KEY AUTO_INCREMENT,
    producer_name VARCHAR(100) NOT NULL,
    producer_address VARCHAR(255) NOT NULL,
    producer_tax_number VARCHAR(10) NOT NULL UNIQUE,
    date_of_agreement DATE NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    producer_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    product_description VARCHAR(255),
    net_purchase_price DECIMAL(10,2) NOT NULL CHECK (net_purchase_price >= 0),
    gross_purchase_price DECIMAL(10,2) NOT NULL CHECK (gross_purchase_price >= 0),
    net_sales_price DECIMAL(10,2) NOT NULL CHECK (net_sales_price >= 0),
    gross_sales_price DECIMAL(10,2) NOT NULL CHECK (gross_sales_price >= 0),
    sales_vat_percentage DECIMAL(5,2) NOT NULL CHECK (sales_vat_percentage >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    customer_surname VARCHAR(100) NOT NULL,
    customer_address VARCHAR(255) NOT NULL
);

ALTER TABLE Products
ADD CONSTRAINT fk_products_producers
FOREIGN KEY (producer_id) REFERENCES Producers(producer_id);

ALTER TABLE Orders
ADD CONSTRAINT fk_orders_products
FOREIGN KEY (product_id) REFERENCES Products(product_id);

ALTER TABLE Orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id);

INSERT INTO Producers (producer_id, producer_name, producer_address, producer_tax_number, date_of_agreement)
VALUES
(1, 'ZARA', 'Warszawa', '1010101010', '2021-12-31'),
(2, 'Mango', 'Szczecin', '2020202020', '2011-04-04'),
(3, 'NoName', 'Olsztyn', '3030303030', '2024-05-17'),
(4, 'BestClothes', 'Zakopane', '4040404040' , '2026-01-01');

INSERT INTO Products (product_id, producer_id, product_name, product_description, net_purchase_price, gross_purchase_price, net_sales_price, gross_sales_price, sales_vat_percentage)
VALUES
(1, 2, 'T-shirt', 'plain white cotton', 40.00, 50.00, 50.00, 60.00, 23),
(2, 1, 'T-shirt', 'plain yellow linen', 30.00, 40.00, 40.00, 50.00, 23),
(3, 1, 'blouse', 'striped black white cotton', 60.00, 70.00, 80.00, 90.00, 23),
(4, 1, 'blouse', 'plain black silk', 200.00, 250.00, 300.00, 350.00, 23),
(5, 3, 'blouse', 'plain blue silk', 210.00, 260.00, 320.00, 330.00, 23),
(6, 3, 'blouse', 'animal print brown black silk', 400.00, 450.00, 500.00, 550.00, 23),
(7, 1, 'blouse', 'animal print pink blue cotton', 120.00, 140.00, 180.00, 200.00, 23),
(8, 2, 'blouse', 'plain brown silk', 70.00, 80.00, 90.00, 100.00, 23),
(9, 3, 'blouse', 'plain black jersey', 50.00, 60.00, 70.00, 80.00, 23),
(10, 1, 'blouse', 'striped black blue jersey', 40.00, 50.00, 60.00, 70.00, 23),
(11, 1, 'skirt', 'plain black silk', 180.00, 210.00, 250.00, 280.00, 23),
(12, 2, 'skirt', 'plain white cotton', 70.00, 90.00, 110.00, 130.00, 23),
(13, 3, 'skirt', 'plain black silk', 220.00, 260.00, 380.00, 410.00, 23),
(14, 4, 'skirt', 'plain black wool', 350.00, 400.00, 450.00, 500.00, 23),
(15, 3, 'jeans', 'blue mom-fit', 60.00, 70.00, 80.00, 90.00, 23),
(16, 4, 'jeans', 'black slim-fit', 90.00, 100.00, 110.00, 120.00, 23),
(17, 2, 'beanie', 'plain black wool', 70.00, 80.00, 90.00, 100.00, 23),
(18, 3, 'beanie', 'plain yellow wool', 150.00, 170.00, 190.00, 210.00, 23),
(19, 4, 'socks', 'plain black silk', 70.00, 80.00, 90.00, 100.00, 23),
(20, 3, 'jacket', 'plain black leather', 300.00, 350.00, 400.00, 450.00, 23);

INSERT INTO Customers (customer_id, customer_name, customer_surname, customer_address)
VALUES
(1, 'Harry', 'Potter', 'Warszawa'),
(2, 'Indiana', 'Jones', 'Szczecin'),
(3, 'James', 'Bond', 'Gdynia'),
(4, 'Luke', 'Skywalker', 'Gniezno'),
(5, 'Jan', 'Kowalski', 'Warszawa'),
(6, 'Maria', 'Sklodowska', 'Warszawa'),
(7, 'Fryderyk', 'Chopin', 'Warszawa'),
(8, 'Magda', 'Gessler', 'Warszawa'),
(9, 'Maria', 'Mariacka', 'Szczebrzeszyn'),
(10, 'Jadwiga', 'Andegawenska', 'Kraków');

INSERT INTO Orders (order_id, customer_id, product_id, order_date)
VALUES
(1, 1, 1, '2026-01-10'),
(2, 3, 4, '2026-01-09'),
(3, 4, 17, '2026-01-07'),
(4, 5, 19, '2026-01-11'),
(5, 4, 13, '2026-01-11'),
(6, 10, 8, '2026-01-04'),
(7, 9, 3, '2026-01-07'),
(8, 8, 14, '2026-01-09'),
(9, 7, 18, '2026-01-11'),
(10, 6, 19, '2026-01-03');

SELECT p.*
FROM Products p
JOIN Producers pr ON p.producer_id = pr.producer_id
WHERE pr.producer_id = 1;

SELECT p.*
FROM Products p
JOIN Producers pr ON p.producer_id = pr.producer_id
WHERE pr.producer_id = 1
ORDER BY p.product_name ASC;

SELECT AVG(gross_sales_price) AS average_price
FROM Products
WHERE producer_id = 1;

SELECT 
    product_id,
    product_name,
    product_description,
    gross_sales_price,
    CASE 
        WHEN gross_sales_price <= (SELECT AVG(gross_sales_price) FROM Products WHERE producer_id = 1)
        THEN 'Cheap'
        ELSE 'Expensive'
    END AS price_group
FROM Products
WHERE producer_id = 1
ORDER BY price_group, gross_sales_price;

SELECT DISTINCT p.product_name
FROM Products p
JOIN Orders o ON p.product_id = o.product_id;

SELECT p.*
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
LIMIT 5;

SELECT SUM(p.gross_sales_price) AS total_order_value
FROM Orders o
JOIN Products p ON o.product_id = p.product_id;

SELECT 
    o.order_id,
    o.order_date,
    p.product_name,
    c.customer_name,
    c.customer_surname
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
JOIN Customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date ASC;

SELECT *
FROM Products
WHERE 
    product_id IS NULL
    OR producer_id IS NULL
    OR product_name IS NULL
    OR product_description IS NULL
    OR net_purchase_price IS NULL
    OR gross_purchase_price IS NULL
    OR net_sales_price IS NULL
    OR gross_sales_price IS NULL
    OR sales_vat_percentage IS NULL;
    
    SELECT 
    p.product_id,
    p.product_name,
    p.product_description,
    p.gross_sales_price,
    COUNT(o.order_id) AS times_ordered
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.product_description, p.gross_sales_price
ORDER BY times_ordered DESC
LIMIT 1;

SELECT 
    order_date,
    COUNT(*) AS number_of_orders
FROM Orders
GROUP BY order_date
ORDER BY number_of_orders DESC
LIMIT 1;

