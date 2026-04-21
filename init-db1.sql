CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    signup_date DATE,
    country VARCHAR(50)
);

INSERT INTO customers (customer_id, first_name, last_name, email, signup_date, country) VALUES
(1, 'Liam', 'Nguyen', 'liam.nguyen@email.com', '2023-01-12', 'Australia'),
(2, 'Olivia', 'Smith', 'olivia.smith@email.com', '2023-02-03', 'USA'),
(3, 'Noah', 'Patel', 'noah.patel@email.com', '2023-02-18', 'India'),
(4, 'Emma', 'Brown', 'emma.brown@email.com', '2023-03-01', 'UK'),
(5, 'Oliver', 'Garcia', 'oliver.garcia@email.com', '2023-03-22', 'Spain'),
(6, 'Ava', 'Khan', 'ava.khan@email.com', '2023-04-05', 'UAE'),
(7, 'Elijah', 'Kim', 'elijah.kim@email.com', '2023-04-19', 'South Korea'),
(8, 'Sophia', 'Müller', 'sophia.mueller@email.com', '2023-05-02', 'Germany'),
(9, 'Lucas', 'Dubois', 'lucas.dubois@email.com', '2023-05-16', 'France'),
(10, 'Isabella', 'Rossi', 'isabella.rossi@email.com', '2023-05-30', 'Italy'),
(11, 'Mason', 'Hernandez', 'mason.hernandez@email.com', '2023-06-10', 'Mexico'),
(12, 'Mia', 'Silva', 'mia.silva@email.com', '2023-06-21', 'Brazil'),
(13, 'Ethan', 'Wilson', 'ethan.wilson@email.com', '2023-07-04', 'Canada'),
(14, 'Charlotte', 'Taylor', 'charlotte.taylor@email.com', '2023-07-18', 'Australia'),
(15, 'Logan', 'Anderson', 'logan.anderson@email.com', '2023-07-29', 'USA'),
(16, 'Amelia', 'Thomas', 'amelia.thomas@email.com', '2023-08-08', 'UK'),
(17, 'James', 'Lee', 'james.lee@email.com', '2023-08-19', 'Singapore'),
(18, 'Harper', 'Martin', 'harper.martin@email.com', '2023-09-01', 'France'),
(19, 'Benjamin', 'Clark', 'benjamin.clark@email.com', '2023-09-14', 'Canada'),
(20, 'Evelyn', 'Lewis', 'evelyn.lewis@email.com', '2023-09-28', 'USA'),
(21, 'Jacob', 'Walker', 'jacob.walker@email.com', '2023-10-05', 'Australia'),
(22, 'Abigail', 'Hall', 'abigail.hall@email.com', '2023-10-18', 'UK'),
(23, 'Michael', 'Allen', 'michael.allen@email.com', '2023-11-02', 'USA'),
(24, 'Emily', 'Young', 'emily.young@email.com', '2023-11-15', 'New Zealand'),
(25, 'Daniel', 'King', 'daniel.king@email.com', '2023-11-28', 'Canada'),
(26, 'Ella', 'Wright', 'ella.wright@email.com', '2023-12-06', 'Australia'),
(27, 'Henry', 'Scott', 'henry.scott@email.com', '2023-12-18', 'UK'),
(28, 'Grace', 'Green', 'grace.green@email.com', '2024-01-03', 'Ireland'),
(29, 'Alexander', 'Baker', 'alex.baker@email.com', '2024-01-14', 'USA'),
(30, 'Chloe', 'Adams', 'chloe.adams@email.com', '2024-01-25', 'Australia'),
(31, 'Jackson', 'Nelson', 'jackson.nelson@email.com', '2024-02-02', 'USA'),
(32, 'Lily', 'Carter', 'lily.carter@email.com', '2024-02-10', 'UK'),
(33, 'Sebastian', 'Mitchell', 'sebastian.mitchell@email.com', '2024-02-18', 'Canada'),
(34, 'Zoe', 'Perez', 'zoe.perez@email.com', '2024-02-25', 'Spain'),
(35, 'Aiden', 'Roberts', 'aiden.roberts@email.com', '2024-03-03', 'Australia'),
(36, 'Hannah', 'Turner', 'hannah.turner@email.com', '2024-03-09', 'USA'),
(37, 'Matthew', 'Phillips', 'matthew.phillips@email.com', '2024-03-15', 'UK'),
(38, 'Aria', 'Campbell', 'aria.campbell@email.com', '2024-03-20', 'Canada'),
(39, 'David', 'Parker', 'david.parker@email.com', '2024-03-25', 'Australia'),
(40, 'Scarlett', 'Evans', 'scarlett.evans@email.com', '2024-03-30', 'USA'),
(41, 'Joseph', 'Edwards', 'joseph.edwards@email.com', '2024-04-02', 'UK'),
(42, 'Victoria', 'Collins', 'victoria.collins@email.com', '2024-04-05', 'Canada'),
(43, 'Samuel', 'Stewart', 'samuel.stewart@email.com', '2024-04-08', 'Australia'),
(44, 'Madison', 'Sanchez', 'madison.sanchez@email.com', '2024-04-10', 'USA'),
(45, 'Gabriel', 'Morris', 'gabriel.morris@email.com', '2024-04-12', 'UK'),
(46, 'Layla', 'Rogers', 'layla.rogers@email.com', '2024-04-14', 'Australia'),
(47, 'Carter', 'Reed', 'carter.reed@email.com', '2024-04-16', 'USA'),
(48, 'Penelope', 'Cook', 'penelope.cook@email.com', '2024-04-18', 'Canada'),
(49, 'Wyatt', 'Morgan', 'wyatt.morgan@email.com', '2024-04-19', 'Australia'),
(50, 'Riley', 'Bell', 'riley.bell@email.com', '2024-04-20', 'UK');


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Apple iPhone 15', 'Electronics', 1499.00),
(2, 'Samsung Galaxy S24', 'Electronics', 1399.00),
(3, 'Sony WH-1000XM5 Headphones', 'Electronics', 549.00),
(4, 'Apple MacBook Air M2', 'Electronics', 1899.00),
(5, 'Dell XPS 13 Laptop', 'Electronics', 1799.00),
(6, 'iPad Air 5th Gen', 'Electronics', 999.00),

(7, 'Nike Air Force 1 Sneakers', 'Clothing', 180.00),
(8, 'Adidas Ultraboost 22', 'Clothing', 260.00),
(9, 'Levi’s 511 Slim Jeans', 'Clothing', 120.00),
(10, 'Uniqlo Basic T-Shirt', 'Clothing', 25.00),
(11, 'North Face Puffer Jacket', 'Clothing', 350.00),
(12, 'Puma Running Shorts', 'Clothing', 60.00),

(13, 'Instant Pot Duo 7-in-1', 'Home', 180.00),
(14, 'Dyson V15 Vacuum Cleaner', 'Home', 1299.00),
(15, 'IKEA Malm Bed Frame', 'Home', 399.00),
(16, 'Philips Air Fryer XXL', 'Home', 220.00),
(17, 'Breville Espresso Machine', 'Home', 799.00),
(18, 'KitchenAid Stand Mixer', 'Home', 699.00),

(19, 'Atomic Habits Book', 'Books', 35.00),
(20, 'The Psychology of Money', 'Books', 30.00),
(21, 'Harry Potter Box Set', 'Books', 120.00),
(22, 'Clean Code by Robert Martin', 'Books', 65.00),
(23, 'The Hobbit Illustrated Edition', 'Books', 55.00),
(24, 'Think and Grow Rich', 'Books', 25.00),

(25, 'Spalding NBA Basketball', 'Sports', 70.00),
(26, 'Yonex Tennis Racket', 'Sports', 220.00),
(27, 'Adidas Football Size 5', 'Sports', 50.00),
(28, 'Fitbit Charge 6', 'Sports', 199.00),
(29, 'Yoga Mat Premium', 'Sports', 40.00),
(30, 'Bowflex Dumbbell Set', 'Sports', 599.00);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    transaction_date DATE,
    quantity INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO transactions (
    transaction_id,
    customer_id,
    product_id,
    transaction_date,
    quantity,
    amount,
    payment_method
)
SELECT 
    id,
    FLOOR(RANDOM()*50 + 1)::INT,         -- customer_id (1–50)
    FLOOR(RANDOM()*30 + 1)::INT,         -- product_id (1–30)
    DATE '2024-01-01' + (RANDOM()*120)::INT,
    FLOOR(RANDOM()*5 + 1)::INT,          -- quantity (1–5)
    0,                                   -- placeholder, update next
    (ARRAY['Credit Card','Debit Card','PayPal','Cash'])[FLOOR(RANDOM()*4)+1]
FROM generate_series(1, 400) AS id;

UPDATE transactions t
SET amount = t.quantity * p.price
FROM products p
WHERE t.product_id = p.product_id;
