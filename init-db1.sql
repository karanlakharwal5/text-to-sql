CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    signup_date DATE,
    country VARCHAR(50)
);

INSERT INTO customers (customer_id, first_name, last_name, email, signup_date, country)
SELECT 
    id,
    'FirstName' || id,
    'LastName' || id,
    'user' || id || '@email.com',
    DATE '2023-01-01' + (RANDOM() * 365)::INT,
    (ARRAY['Australia','USA','UK','India','Canada','Germany'])[FLOOR(RANDOM()*6)+1]
FROM generate_series(1, 50) AS id;



CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, category, price)
SELECT 
    id,
    'Product_' || id,
    (ARRAY['Electronics','Clothing','Home','Books','Sports'])[FLOOR(RANDOM()*5)+1],
    ROUND((10 + RANDOM() * 990)::NUMERIC, 2)
FROM generate_series(1, 30) AS id;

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
