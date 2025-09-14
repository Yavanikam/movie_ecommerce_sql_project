create database movie_ecommerce;
use move_ecommerce;
USE movie_ecommerce;
create table genres (
genre_id INT auto_increment primary key,
genre_name varchar(100) NOT NULL
);
insert into genres (genre_name)
VALUES
('Action'),
('Comedy'),
('Drama'),
('Thriller'),
('Sci-Fi'),
('Romance');
select * from genres;

create table movies (
movie_id int auto_increment primary key,
title varchar(200) NOT NULL,
release_year year,
price decimal(5,2) NOT NULL,
genre_id int,
foreign key (genre_id) references genres(genre_id)
);
select * from genres;
insert into movies (title, release_year, price, genre_id)
VALUES
('Inception', 2010, 12.99, 5),
('The Hangover', 2009, 9.99, 2), 
('Titanic', 1997, 8.50, 6),      
('The Dark Knight', 2008, 14.99, 1), 
('Parasite', 2019, 10.99, 3),    
('A Quiet Place', 2018, 11.99, 4);
select * from genres;
CREATE TABLE users (
    u_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE users;
CREATE TABLE users (
    u_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TRIGGER IF EXISTS encrypt_password_before_insert;
DROP TRIGGER IF EXISTS encrypt_password_before_update;

USE movie_ecommerce;   
DELIMITER $$

CREATE TRIGGER encrypt_password_before_insert
BEFORE INSERT ON users
FOR EACH ROW
BEGIN
  -- Hash the incoming plain-text password using SHA-256
  SET NEW.password = SHA2(NEW.password, 256);
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER encrypt_password_before_update
BEFORE UPDATE ON users
FOR EACH ROW
BEGIN
  -- only hash when the incoming password is different from the old one
  IF NEW.password IS NOT NULL AND NEW.password <> OLD.password THEN
    -- If the incoming password is NOT 64 chars long, assume it's plain text and hash it.
    IF CHAR_LENGTH(NEW.password) <> 64 THEN
      SET NEW.password = SHA2(NEW.password, 256);
    END IF;
  END IF;
END$$

DELIMITER ;

INSERT INTO users (name, email, password)
VALUES ('Test User', 'test@example.com', 'PlainSecret123');

SELECT u_id, name, email, password, CHAR_LENGTH(password) AS pass_len, created_at
FROM users
WHERE email = 'test@example.com';

SHOW TRIGGERS;

SELECT u_id, name
FROM users
WHERE email = 'test@example.com'
  AND password = SHA2('PlainSecret123', 256);
  
  
  
  CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,       -- unique ID for each order
    user_id INT NOT NULL,                          -- who placed the order
    movie_id INT NOT NULL,                         -- which movie was ordered
    quantity INT DEFAULT 1,                        -- how many copies of the movie
    total_price DECIMAL(8,2),                      -- final price for this order
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,-- when the order was placed
    FOREIGN KEY (u_id) REFERENCES users(u_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

DESC users;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,       -- unique ID for each order
    u_id INT NOT NULL,                             -- who placed the order (links to users.u_id)
    movie_id INT NOT NULL,                         -- which movie was ordered (links to movies.movie_id)
    quantity INT DEFAULT 1,                        -- how many copies of the movie
    total_price DECIMAL(8,2),                      -- final price for this order
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,-- when the order was placed
    FOREIGN KEY (u_id) REFERENCES users(u_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
INSERT INTO users (name, email, password) VALUES
('Alice', 'alice@example.com', SHA2('Alice@123', 256)),
('Bob', 'bob@example.com', SHA2('Bob@123', 256)),
('Charlie', 'charlie@example.com', SHA2('Charlie@123', 256)),
('Diana', 'diana@example.com', SHA2('Diana@123', 256)),
('Ethan', 'ethan@example.com', SHA2('Ethan@123', 256));

INSERT INTO users (name, email, password) VALUES
('Frank', 'frank@example.com', SHA2('Frank@123', 256)),
('Grace', 'grace@example.com', SHA2('Grace@123', 256)),
('Hannah', 'hannah@example.com', SHA2('Hannah@123', 256)),
('Ivan', 'ivan@example.com', SHA2('Ivan@123', 256)),
('Julia', 'julia@example.com', SHA2('Julia@123', 256));

INSERT INTO movies (title, release_year, price, genre_id)
VALUES
('Interstellar', 2014, 13.99, 5),   -- Sci-Fi
('Joker', 2019, 11.50, 3),          -- Drama
('Avengers: Endgame', 2019, 15.99, 1), -- Action
('The Godfather', 1972, 12.50, 3),  -- Drama/Crime
('Frozen', 2013, 7.99, 4),          -- Animation
('Coco', 2017, 8.99, 4),            -- Animation
('Shutter Island', 2010, 10.99, 6), -- Thriller
('Gladiator', 2000, 9.99, 1);       -- Action

INSERT INTO orders (u_id, movie_id, quantity, total_price)
VALUES
(1, 2, 1, 9.99),       -- Alice buys The Hangover
(2, 4, 2, 29.98),      -- Bob buys 2 copies of The Dark Knight
(3, 1, 1, 12.99),      -- Charlie buys Inception
(4, 5, 3, 32.97),      -- Diana buys 3 copies of Parasite
(5, 3, 1, 8.50),       -- Ethan buys Titanic
(1, 7, 2, 21.98),      -- Alice buys 2 copies of Shutter Island
(2, 8, 1, 9.99),       -- Bob buys Gladiator
(3, 10, 1, 11.50);     -- Charlie buys Joker

SELECT 
    o.order_id,
    u.name AS customer_name,
    m.title AS movie_title,
    o.quantity,
    o.total_price,
    o.order_date
FROM orders o
JOIN users u ON o.u_id = u.u_id
JOIN movies m ON o.movie_id = m.movie_id
ORDER BY o.order_date DESC;


SELECT 
    u.name AS customer_name,
    SUM(o.total_price) AS total_spent,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN users u ON o.u_id = u.u_id
GROUP BY u.u_id, u.name
ORDER BY total_spent DESC;


SELECT 
    m.title AS movie_title,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.total_price) AS total_revenue
FROM orders o
JOIN movies m ON o.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
ORDER BY total_revenue DESC;


SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(o.total_price) AS monthly_sales
FROM orders o
GROUP BY month
ORDER BY month;


USE movie_ecommerce;

SHOW COLUMNS FROM movies;
SHOW COLUMNS FROM orders;
SHOW COLUMNS FROM users;

ALTER TABLE movies
ADD COLUMN available_stock INT DEFAULT 10 CHECK (available_stock >= 0);

SELECT * FROM movies
WHERE price IS NULL OR price <= 0
   OR (COALESCE(available_stock, 0) < 0)
   OR (release_year IS NOT NULL AND (release_year < 1900 OR release_year > YEAR(CURDATE())));
   
   SELECT o.*, m.price
FROM orders o
LEFT JOIN movies m ON o.movie_id = m.movie_id
WHERE o.quantity IS NULL OR o.quantity <= 0
   OR o.total_price IS NULL
   OR ABS(o.total_price - (o.quantity * COALESCE(m.price,0))) > 0.01;
   
   SELECT email, COUNT(*) cnt FROM users GROUP BY email HAVING cnt > 1;
   
   -- movies: price positive, stock non-negative, release_year reasonable
ALTER TABLE movies
  ADD CONSTRAINT chk_movies_price_positive CHECK (price > 0),
  ADD CONSTRAINT chk_movies_stock_nonneg CHECK (available_stock >= 0),
  ADD CONSTRAINT chk_movies_release_year CHECK (release_year IS NULL OR release_year >= 1900);

-- orders: quantity positive, total_price non-negative
ALTER TABLE orders
  ADD CONSTRAINT chk_orders_quantity_positive CHECK (quantity > 0),
  ADD CONSTRAINT chk_orders_total_nonneg CHECK (total_price >= 0);
  
  ALTER TABLE orders
  MODIFY COLUMN total_price DECIMAL(8,2) NOT NULL DEFAULT 0.00;
  
  CREATE INDEX idx_orders_u_id ON orders(u_id);
CREATE INDEX idx_orders_movie_id ON orders(movie_id);
CREATE INDEX idx_movies_title ON movies(title);
CREATE INDEX idx_orders_order_date ON orders(order_date);

-- drop existing triggers to avoid conflicts
DROP TRIGGER IF EXISTS trg_orders_before_insert;
DROP TRIGGER IF EXISTS trg_orders_after_insert;
DROP TRIGGER IF EXISTS trg_orders_before_update;
DROP TRIGGER IF EXISTS trg_orders_after_update;

DELIMITER $$

-- BEFORE INSERT: validate and set total_price
CREATE TRIGGER trg_orders_before_insert
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
  DECLARE v_price DECIMAL(10,2);
  DECLARE v_stock INT;

  -- lock movie row and get price & stock
  SELECT price, available_stock INTO v_price, v_stock
  FROM movies
  WHERE movie_id = NEW.movie_id
  FOR UPDATE;

  IF v_price IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie does not exist';
  END IF;

  IF NEW.quantity IS NULL OR NEW.quantity <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be > 0';
  END IF;

  IF v_stock < NEW.quantity THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock for this movie';
  END IF;

  SET NEW.total_price = ROUND(v_price * NEW.quantity, 2);
END$$

-- AFTER INSERT: reduce stock
CREATE TRIGGER trg_orders_after_insert
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
  UPDATE movies
  SET available_stock = available_stock - NEW.quantity
  WHERE movie_id = NEW.movie_id;
END$$

-- BEFORE UPDATE: check feasibility, compute new total_price
CREATE TRIGGER trg_orders_before_update
BEFORE UPDATE ON orders
FOR EACH ROW
BEGIN
  DECLARE v_price DECIMAL(10,2);
  DECLARE v_stock INT;
  DECLARE effective_stock INT;

  -- get price & stock for the NEW movie row (lock it)
  SELECT price, available_stock INTO v_price, v_stock
  FROM movies
  WHERE movie_id = NEW.movie_id
  FOR UPDATE;

  IF v_price IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie does not exist';
  END IF;

  IF NEW.quantity IS NULL OR NEW.quantity <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be > 0';
  END IF;

  -- If same movie: the current available_stock has already subtracted OLD.quantity.
  IF NEW.movie_id = OLD.movie_id THEN
    SET effective_stock = v_stock + OLD.quantity; -- restore old quantity for check
  ELSE
    SET effective_stock = v_stock;
  END IF;

  IF effective_stock < NEW.quantity THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock for update';
  END IF;

  SET NEW.total_price = ROUND(v_price * NEW.quantity, 2);
END$$

-- AFTER UPDATE: adjust stocks correctly
CREATE TRIGGER trg_orders_after_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
  IF NEW.movie_id = OLD.movie_id THEN
    -- adjust by the difference (can be negative)
    UPDATE movies
    SET available_stock = available_stock - (NEW.quantity - OLD.quantity)
    WHERE movie_id = NEW.movie_id;
  ELSE
    -- restore old movie stock
    UPDATE movies
    SET available_stock = available_stock + OLD.quantity
    WHERE movie_id = OLD.movie_id;
    -- deduct new movie stock
    UPDATE movies
    SET available_stock = available_stock - NEW.quantity
    WHERE movie_id = NEW.movie_id;
  END IF;
END$$

DELIMITER ;

INSERT INTO orders (u_id, movie_id, quantity)
VALUES (1, 1, 1);

SELECT * FROM orders ORDER BY order_id DESC LIMIT 5;
SELECT movie_id, title, available_stock FROM movies WHERE movie_id = 1;

INSERT INTO orders (u_id, movie_id, quantity)
VALUES (1, 1, 9999);

-- assume order_id = 1 exists
UPDATE orders SET quantity = 1000 WHERE order_id = 1;

-- reduce from 2 to 1, stock should increase by 1
UPDATE orders SET quantity = 1 WHERE order_id = 2;
SELECT movie_id, title, available_stock FROM movies WHERE movie_id = (SELECT movie_id FROM orders WHERE order_id = 2);



SELECT title, price
FROM movies
ORDER BY price DESC
LIMIT 1;

SELECT title, price
FROM movies
ORDER BY price ASC
LIMIT 1;

SELECT g.genre_name, COUNT(m.movie_id) AS total_movies
FROM genres g
LEFT JOIN movies m ON g.genre_id = m.genre_id
GROUP BY g.genre_name
ORDER BY total_movies DESC;

USE movie_ecommerce;

SELECT 
    u.u_id,
    u.name AS customer_name,
    m.title AS movie_title,
    o.quantity,
    o.total_price,
    o.order_date
FROM orders o
JOIN users u ON o.u_id = u.u_id
JOIN movies m ON o.movie_id = m.movie_id
ORDER BY u.u_id, o.order_date;

SELECT 
    u.u_id,
    u.name AS customer_name,
    SUM(o.total_price) AS total_spent
FROM orders o
JOIN users u ON o.u_id = u.u_id
GROUP BY u.u_id, u.name
ORDER BY total_spent DESC
LIMIT 3;

SELECT 
    m.title AS movie_title,
    COUNT(o.order_id) AS times_ordered,
    SUM(o.quantity) AS total_copies_sold,
    SUM(o.total_price) AS total_revenue
FROM orders o
JOIN movies m ON o.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
ORDER BY total_copies_sold DESC
LIMIT 5;

SELECT 
    g.genre_name,
    SUM(o.quantity) AS total_copies_sold,
    SUM(o.total_price) AS total_revenue
FROM orders o
JOIN movies m ON o.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY total_revenue DESC;


SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_price) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

SELECT 
    u.name AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_price) AS total_spent
FROM orders o
JOIN users u ON o.u_id = u.u_id
GROUP BY u.u_id, u.name
ORDER BY total_orders DESC, total_spent DESC
LIMIT 5;

SELECT 
    g.genre_name AS genre_name,
    SUM(o.total_price) AS total_revenue,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN movies m ON o.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY total_revenue DESC;

SELECT 
    g.genre_name,
    SUM(o.total_price) AS total_revenue,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_price) / COUNT(o.order_id), 2) AS avg_revenue_per_order
FROM orders o
JOIN movies m ON o.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY avg_revenue_per_order DESC;
USE movie_ecommerce;















































