USE retailhub;

-- Q1: Full Order Details (4-table JOIN across Customers, Orders, Order_Items, Products)
SELECT
    o.order_id,
    o.order_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    ROUND(oi.quantity * oi.unit_price, 2) AS line_total,
    o.status
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Items oi ON o.order_id = oi.order_id
INNER JOIN Products p ON oi.product_id = p.product_id
ORDER BY o.order_id, oi.order_item_id;

-- Q2: Top Customers by Total Spend (LEFT JOIN + GROUP BY + COALESCE)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, customer_name, c.city
ORDER BY total_revenue DESC;

-- Q3: Gross Revenue and Units Sold by Category
SELECT
    cat.category_name,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS category_revenue
FROM Categories cat
LEFT JOIN Products p ON cat.category_id = p.category_id
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY cat.category_id, cat.category_name
ORDER BY category_revenue DESC;

-- Q4: Low-Stock Products Needing Restock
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
WHERE i.quantity_available <= 10
ORDER BY i.quantity_available ASC, p.product_name ASC;

-- Q5: Rank Customers Overall and Within Their City (CTE + RANK / DENSE_RANK)
WITH customer_totals AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        c.city,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_spent
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id = o.customer_id
    LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, customer_name, c.city
)
SELECT
    customer_name,
    city,
    total_spent,
    DENSE_RANK() OVER (ORDER BY total_spent DESC) AS overall_rank,
    DENSE_RANK() OVER (PARTITION BY city ORDER BY total_spent DESC) AS city_rank
FROM customer_totals
ORDER BY overall_rank, customer_name;

-- Q6: Cumulative Revenue Over Time by Order Date (Window SUM OVER)
WITH daily_orders AS (
    SELECT
        o.order_id,
        DATE(o.order_date) AS order_day,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM Orders o
    INNER JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, DATE(o.order_date)
)
SELECT
    order_day,
    order_id,
    order_total,
    SUM(order_total) OVER (ORDER BY order_day, order_id) AS running_total_revenue
FROM daily_orders
ORDER BY order_day, order_id;

-- Q7: Orders Above Average Order Value (Scalar Subquery in HAVING)
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.status,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, customer_name, o.status
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(order_sum)
    FROM (
        SELECT SUM(quantity * unit_price) AS order_sum
        FROM Order_Items
        GROUP BY order_id
    ) AS avg_calc
)
ORDER BY order_total DESC;

-- Q8: Products That Have Never Been Ordered (NOT EXISTS Subquery)
SELECT
    p.product_id,
    p.product_name,
    p.price,
    i.quantity_available
FROM Products p
LEFT JOIN Inventory i ON p.product_id = i.product_id
WHERE NOT EXISTS (
    SELECT 1
    FROM Order_Items oi
    WHERE oi.product_id = p.product_id
)
ORDER BY p.product_id;