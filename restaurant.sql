START TRANSACTION;

DROP TABLE IF EXISTS restaurant, customers, menus, orders;

CREATE TABLE menus (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
menu_items text
);

CREATE TABLE restaurant (
id int NOT NULL PRIMARY KEY AUTO_INCREMENT,
address VARCHAR(80) NOT NULL,
phone_number INT NOT NULL,
manager VARCHAR(80) NOT NULL,
menus_id INT NOT NULL REFERENCES menus(id)
);

CREATE TABLE customers (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50),
rewards_number INT
);

CREATE TABLE orders (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL REFERENCES customers(id),
time_ordered TIMESTAMP NOT NULL,
total INT NOT NULL,
restaurants_id INT NOT NULL REFERENCES restaurant(id)
);

COMMIT;