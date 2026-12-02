--- making a table for coffee shop
--- lets make menu_items first.
CREATE TABLE menu_items (
    item_id SERIAL PRIMARY KEY,
    itemName VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL CHECK (category IN ('Pastry', 'Non-Coffee', 'Coffee')),
    price NUMERIC(10,0) NOT NULL DEFAULT 0
);

--- after that, maybe i should add customers
CREATE TABLE customers (
    customerID SERIAL PRIMARY KEY,
    customerName VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL DEFAULT CURRENT_DATE, --- automatic current date
    email VARCHAR(255) NOT NULL UNIQUE
);

--- the last table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customerID), --- take notes from customers transactions
    item_id INT NOT NULL REFERENCES menu_items(item_id), --- take notes on what menu the customer purchase
    quantity INT NOT NULL CHECK (quantity > 0),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE --- well you know.
);

--- insert all the table with data examples.
INSERT INTO menu_items (itemName, category, price)
VALUES
    ('Espresso', 'Coffee', 20000),
    ('Iced Caramel Latte', 'Coffee', 32000),
    ('Americano', 'Coffee', 24000),
    ('Matcha Latte', 'Non-Coffee', 30000),
    ('Butter Croissant', 'Pastry', 22000),
    ('Almond Danish', 'Pastry', 28000);

INSERT INTO customers (customerName, join_date, email)
VALUES
    ('Budi Santoso', '2026-10-01', 'budi.santoso@email.com'),
    ('Siti Aminah', '2026-10-15', 'siti.aminah@email.com'),
    ('Rizky Pratama', '2026-11-02', 'rizky.p@email.com'),
    ('Nadia Putri', '2026-11-20', 'nadia.putri@email.com');

INSERT INTO orders (customer_id, item_id, quantity, order_date)
VALUES
    (1, 2, 2, '2026-11-25'),
    (2, 5, 1, '2026-11-25'),
    (1, 1, 1, '2026-11-26'),
    (3, 4, 3, '2026-11-26'),
    (4, 2, 1, '2026-11-27'),
    (2, 3, 2, '2026-11-28'),
    (1, 2, 1, '2026-11-29'),
    (3, 5, 2, '2026-11-30');

SELECT * FROM menu_items
WHERE category = 'Pastry'
ORDER BY price DESC; --- FROM BIGGEST TO LOWEST price
