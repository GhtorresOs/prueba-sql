DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS shippers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    productid INT  PRIMARY KEY,
    productname VARCHAR(100) NOT NULL
);

CREATE TABLE customers (
    customerid INT  PRIMARY KEY,
    contactname VARCHAR(100) NOT NULL
);

CREATE TABLE shippers (
    shipperid INT  PRIMARY KEY,
    companyname VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    orderid INT  PRIMARY KEY,
    customerid INT NOT NULL,
    shipvia INT NOT NULL,
    orderdate DATE NOT NULL,
    FOREIGN KEY (customerid) REFERENCES customers(customerid),
    FOREIGN KEY (shipvia) REFERENCES shippers(shipperid)
);

CREATE TABLE order_details (
    orderdetailid int  PRIMARY KEY,
    orderid INT NOT NULL,
    productid INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    FOREIGN KEY (orderid) REFERENCES orders(orderid),
    FOREIGN KEY (productid) REFERENCES products(productid)
);



INSERT INTO products (productname) VALUES
('Laptop Gamer ASUS'),
('Mouse Inalámbrico Logitech'),
('Teclado Mecánico Redragon'),
('Monitor Samsung 27”'),
('Impresora HP DeskJet'),
('Auriculares HyperX Cloud'),
('Disco Duro Externo 1TB'),
('Memoria USB 32GB'),
('Silla Ergonómica'),
('Webcam Logitech HD');

INSERT INTO customers (contactname) VALUES
('Juan Pérez'),
('María González'),
('Carlos Ramírez'),
('Ana Torres'),
('Felipe Muñoz'),
('Sofía Castro'),
('Diego Herrera'),
('Valentina Rojas');

INSERT INTO shippers (companyname) VALUES
('DHL'),
('FedEx'),
('UPS'),
('Chilexpress'),
('Correos de Chile');

INSERT INTO orders (customerid, shipvia, orderdate) VALUES
(1, 1, '2025-09-01'),
(2, 2, '2025-09-01'),
(3, 3, '2025-09-02'),
(4, 1, '2025-09-02'),
(5, 4, '2025-09-03'),
(6, 2, '2025-09-03'),
(7, 5, '2025-09-03'),
(8, 1, '2025-09-03');

INSERT INTO order_details (orderid, productid, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(2, 4, 2),
(3, 5, 1),
(3, 6, 2),
(4, 7, 1),
(5, 8, 3),
(6, 9, 1),
(6, 10, 2),
(7, 1, 1),
(7, 3, 1),
(8, 2, 5);
