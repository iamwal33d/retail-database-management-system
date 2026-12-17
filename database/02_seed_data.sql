USE retailhub;

-- 1. Categories
INSERT INTO Categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Furniture'),
('Home & Kitchen');

-- 2. Customers
INSERT INTO Customers (first_name, last_name, email, city, registration_date) VALUES
('Ahmed', 'Khan', 'ahmed.khan@example.com', 'Seattle', '2026-10-12'),
('Sarah', 'Chen', 'sarah.chen@example.com', 'Bellevue', '2026-11-03'),
('John', 'Miller', 'john.miller@example.com', 'Renton', '2026-11-18'),
('Priya', 'Patel', 'priya.patel@example.com', 'Redmond', '2026-11-25'),
('David', 'Kim', 'david.kim@example.com', 'Bothell', '2026-12-01');

-- 3. Products (category_id 1=Electronics, 2=Clothing, 3=Furniture, 4=Home & Kitchen)
INSERT INTO Products (category_id, product_name, price, stock) VALUES
(1, 'Wireless Noise-Canceling Headphones', 149.99, 25),
(1, 'Mechanical Keyboard', 89.50, 8),
(2, 'Heavyweight Cotton Hoodie', 54.00, 40),
(2, 'Slim Taper Chinos', 48.00, 6),
(3, 'Minimalist Oak Desk', 279.00, 12),
(3, 'Ergonomic Mesh Office Chair', 199.99, 4),
(4, 'Stainless Electric Kettle', 39.99, 30),
(4, 'Cast Iron Dutch Oven', 74.50, 5);

-- 4. Orders
INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2026-12-01 10:15:00', 'Delivered'),
(1, '2026-12-05 16:40:00', 'Shipped'),
(2, '2026-12-03 12:20:00', 'Delivered'),
(3, '2026-12-07 18:05:00', 'Pending'),
(4, '2026-12-09 14:50:00', 'Delivered'),
(5, '2026-12-12 09:30:00', 'Shipped');

-- 5. Order_Items (capturing unit_price at time of order)
INSERT INTO Order_Items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 149.99),
(1, 7, 1, 39.99),
(2, 2, 1, 89.50),
(2, 3, 2, 54.00),
(3, 5, 1, 279.00),
(3, 6, 1, 199.99),
(4, 4, 2, 48.00),
(5, 8, 1, 74.50),
(5, 3, 1, 54.00),
(6, 1, 1, 149.99),
(6, 2, 1, 89.50);

-- 6. Payments
INSERT INTO Payments (order_id, amount, payment_method, payment_date) VALUES
(1, 189.98, 'Credit Card', '2026-12-01 10:16:00'),
(2, 197.50, 'Debit Card', '2026-12-05 16:41:00'),
(3, 478.99, 'Credit Card', '2026-12-03 12:21:00'),
(4, 96.00, 'PayPal', '2026-12-07 18:06:00'),
(5, 128.50, 'Credit Card', '2026-12-09 14:51:00'),
(6, 239.49, 'Gift Card', '2026-12-12 09:31:00');

-- 7. Inventory (tracking warehouse available stock per product)
INSERT INTO Inventory (product_id, quantity_available) VALUES
(1, 25),
(2, 8),
(3, 40),
(4, 6),
(5, 12),
(6, 4),
(7, 30),
(8, 5);