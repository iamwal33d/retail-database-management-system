RetailHub Database Management System

Overview
RetailHub is a MySQL relational database built to manage customers, categories, products, orders, payments, and inventory for a retail business.
Database Schema
The database uses 7 normalized tables connected with primary keys, foreign keys, and check constraints. See documentation/retailhub_erd.png for the full entity relationship diagram.
![RetailHub ERD](documentation/retailhub_erd.png)
- Categories: stores product categories
- Customers: stores customer profiles, unique emails, and registration dates
- Products: stores product details, prices, catalog stock, and category links
- Orders: tracks customer orders, timestamps, and statuses
- Order_Items: junction table connecting orders to products with historical unit prices
- Payments: records order payments and payment methods
- Inventory: tracks live available warehouse stock per product

Key Features
- Multi-table joins, GROUP BY summaries, and COALESCE handling for zero-order records
- Window functions (DENSE_RANK and cumulative SUM OVER) and subqueries (HAVING and NOT EXISTS)
- Two views for reusable reporting: vw_order_summaries and vw_low_inventory
- Four indexes on frequently filtered and joined columns
- Safe multi-step order placement using START TRANSACTION, COMMIT, and ROLLBACK

How to Run
1. Open MySQL Workbench and connect to your local MySQL server.
2. Run database/00_setup.sql to create and select the retailhub database.
3. Run database/01_create_tables.sql to build all 7 tables.
4. Run database/02_seed_data.sql to load sample data (48 base rows; 51 rows after running the sample order transaction).
5. Run database/03_analytical_queries.sql to inspect business insights.
6. Run database/04_views_indexes_transactions.sql to create views, indexes, and test transactions.