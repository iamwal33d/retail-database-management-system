USE retailhub;

CREATE OR REPLACE VIEW vw_order_summaries AS
SELECT
    o.order_id,
    o.order_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    o.status,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS order_total
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, customer_name, c.city, o.status;

CREATE OR REPLACE VIEW vw_low_inventory AS
SELECT
    p.product_id,
    p.product_name,
    cat.category_name,
    i.quantity_available,
    p.stock AS catalog_stock,
    p.price
FROM Inventory i
INNER JOIN Products p ON i.product_id = p.product_id
INNER JOIN Categories cat ON p.category_id = cat.category_id
WHERE i.quantity_available <= 10;

CREATE INDEX idx_orders_customer_status ON Orders (customer_id, status);
CREATE INDEX idx_order_items_order_product ON Order_Items (order_id, product_id);
CREATE INDEX idx_payments_order_date ON Payments (order_id, payment_date);
CREATE INDEX idx_products_category_price ON Products (category_id, price);

START TRANSACTION;

INSERT INTO Orders (customer_id, order_date, status)
VALUES (1, NOW(), 'Pending');

SET @new_order_id = LAST_INSERT_ID();

INSERT INTO Order_Items (order_id, product_id, quantity, unit_price)
VALUES (@new_order_id, 3, 2, 54.00);

UPDATE Inventory
SET quantity_available = quantity_available - 2
WHERE product_id = 3 AND quantity_available >= 2;

UPDATE Products
SET stock = stock - 2
WHERE product_id = 3 AND stock >= 2;

INSERT INTO Payments (order_id, amount, payment_method, payment_date)
VALUES (@new_order_id, 108.00, 'Credit Card', NOW());

COMMIT;