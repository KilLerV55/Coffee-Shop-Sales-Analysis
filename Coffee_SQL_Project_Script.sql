
CREATE DATABASE coffeeshop;
USE coffeeshop;


-- CATEGORY TABLE

CREATE TABLE category (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO category VALUES
(1,'espresso'),
(2,'latte'),
(3,'cappuccino'),
(4,'coldbrew'),
(5,'mocha');

-- BRAND TABLE

CREATE TABLE brand (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO brand VALUES
(1,'StarBeans'),
(2,'CafeAroma'),
(3,'BrewCrew');

-- PRODUCT TABLE

CREATE TABLE product (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    brandid INT NOT NULL,
    categoryid INT NOT NULL,
    price INT NOT NULL,
    FOREIGN KEY (brandid) REFERENCES brand(id),
    FOREIGN KEY (categoryid) REFERENCES category(id)
);

INSERT INTO product(id,name,brandid,categoryid,price) VALUES
(1,'Espresso Shot',1,1,120),
(2,'Americano',1,1,150),
(3,'Cafe Latte',2,2,180),
(4,'Vanilla Latte',2,2,200),
(5,'Cappuccino',3,3,190),
(6,'Cold Brew',3,4,220),
(7,'Mocha',2,5,210);


-- CUSTOMER TABLE

CREATE TABLE customer (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phoneNumber BIGINT NOT NULL,
    nearorfar VARCHAR(20) NOT NULL
);



INSERT INTO customer(id,name,phoneNumber,nearorfar) VALUES
(1,'Rahul',9876543210,'near'),
(2,'Anita',9123456789,'far'),
(3,'Karan',9988776655,'near'),
(4,'Sneha',9898989898,'far');


-- ORDERS TABLE

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customerid INT NOT NULL,
    orderdate DATE NOT NULL,
    weekday VARCHAR(20) NOT NULL,
    FOREIGN KEY (customerid) REFERENCES customer(id)
);

INSERT INTO orders VALUES
(1,1,'2023-08-01','Weekday'),
(2,2,'2023-08-02','Weekday'),
(3,3,'2023-08-03','Weekday'),
(4,4,'2023-08-05','Weekend'),
(5,1,'2023-08-06','Weekend');


-- ORDER DETAILS TABLE

CREATE TABLE ordersdetails (
    id INT PRIMARY KEY,
    orderid INT NOT NULL,
    productid INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (orderid) REFERENCES orders(id),
    FOREIGN KEY (productid) REFERENCES product(id)
);

INSERT INTO ordersdetails VALUES
(1,1,1,2),
(2,1,3,1),
(3,2,4,2),
(4,3,5,1),
(5,4,6,3),
(6,4,7,1),
(7,5,2,2);


-- QUERIES FOR EXECUTION


-- All tables
SELECT * FROM category;
SELECT * FROM brand;
SELECT * FROM product;
SELECT * FROM customer;
SELECT * FROM orders;
SELECT * FROM ordersdetails;

-- Sales overview
-- total number of products sold
SELECT SUM(quantity) AS totalQuantity FROM ordersdetails;

-- total sales
SELECT SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN product p ON p.id = od.productid;

-- Brand wise Sales overview
-- quantity
SELECT b.name, SUM(od.quantity) AS totalQuantity
FROM ordersdetails od
JOIN product p ON p.id = od.productid
JOIN brand b ON b.id = p.brandid
GROUP BY b.id;

-- sales
SELECT b.name, SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN product p ON p.id = od.productid
JOIN brand b ON b.id = p.brandid
GROUP BY b.id;

-- Category wise Sales overview
-- quantity
SELECT c.name, SUM(od.quantity) AS totalQuantity
FROM ordersdetails od
JOIN product p ON p.id = od.productid
JOIN category c ON c.id = p.categoryid
GROUP BY c.id;

-- sales
SELECT c.name, SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN product p ON p.id = od.productid
JOIN category c ON c.id = p.categoryid
GROUP BY c.id;

-- Locality wise Sales overview
-- quantity
SELECT cm.nearorfar, SUM(od.quantity) AS totalQuantity
FROM ordersdetails od
JOIN orders o ON o.id = od.orderid
JOIN customer cm ON cm.id = o.customerid
GROUP BY cm.nearorfar;

-- sales
SELECT cm.nearorfar, SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN orders o ON o.id = od.orderid
JOIN customer cm ON cm.id = o.customerid
JOIN product p ON p.id = od.productid
GROUP BY cm.nearorfar;

-- Best category for top brand
SELECT b.name, c.name, SUM(od.quantity) AS totalorders,
SUM(od.quantity * p.price) AS sales
FROM brand b
JOIN product p ON p.brandid = b.id
JOIN category c ON c.id = p.categoryid
JOIN ordersdetails od ON od.productid = p.id
WHERE b.name = 'CafeAroma'
GROUP BY c.name;

-- Product wise sales
SELECT p.name, SUM(p.price * od.quantity) AS sales
FROM product p
JOIN ordersdetails od ON od.productid = p.id
GROUP BY p.name
ORDER BY sales DESC;

-- Product wise quantity
SELECT b.name, p.name, SUM(od.quantity) AS sales
FROM product p
JOIN ordersdetails od ON od.productid = p.id
JOIN brand b ON b.id = p.brandid
GROUP BY p.name
ORDER BY sales Desc;

-- Weekday vs Weekend sales
SELECT o.weekday,
SUM(od.quantity) AS totalquantity,
SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN orders o ON od.orderid = o.id
JOIN product p ON p.id = od.productid
GROUP BY o.weekday
ORDER BY totalsales DESC;

-- Best customers
SELECT cm.id,
SUM(od.quantity) AS totalquantity,
SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN orders o ON od.orderid = o.id
JOIN product p ON p.id = od.productid
JOIN customer cm ON cm.id = o.customerid
GROUP BY cm.id
ORDER BY totalsales DESC;

-- Sales in date range
SELECT o.orderdate,
SUM(od.quantity * p.price) AS totalsales
FROM ordersdetails od
JOIN orders o ON o.id = od.orderid
JOIN product p ON p.id = od.productid
WHERE o.orderdate BETWEEN '2023-08-01' AND '2023-08-10'
GROUP BY o.orderdate
ORDER BY o.orderdate;

select c.name, p.price 
from category c inner join
 product p on p.categoryid = c.id;

