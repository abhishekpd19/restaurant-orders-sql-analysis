-- =====================================================================
-- RESTAURANT ORDERS ANALYSIS
-- Data: restaurant_db (order_details and menu_items), Jan - Mar 2023
--
-- How to use: run create_restaurant_db.sql first to build the database,
-- then run the queries below one by one in MySQL Workbench.
-- =====================================================================

USE restaurant_db;


-- =====================================================================
-- PART 1: ORDERS ANALYSIS (order_details table)
-- =====================================================================

-- View all order details
SELECT * FROM order_details;

-- View orders sorted by date
SELECT * FROM order_details
ORDER BY order_date;

-- Earliest order date
SELECT MIN(order_date) FROM order_details;

-- Date range covered by the data
SELECT MIN(order_date), MAX(order_date) FROM order_details;

-- Number of unique orders
SELECT COUNT(DISTINCT order_id) FROM order_details;

-- Total number of order lines (137 of these have no item recorded)
SELECT COUNT(*) FROM order_details;

-- Orders with the most items
SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

-- Orders with more than 12 items
SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
HAVING num_items > 12;

-- How many orders had more than 12 items
SELECT COUNT(*) FROM (SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
HAVING num_items > 12) AS num_orders;


-- =====================================================================
-- PART 2: MENU AND ORDERS ANALYSIS (menu_items joined to order_details)
-- =====================================================================

-- View both tables
SELECT * FROM menu_items;
SELECT * FROM order_details;

-- Combine the two tables into one
SELECT * FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id;

-- Least ordered items (excludes order lines with no item recorded)
SELECT item_name, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE od.item_id IS NOT NULL
GROUP BY item_name
ORDER BY num_purchases;

-- Most ordered items and their categories (excludes order lines with no item recorded)
SELECT item_name, category, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE od.item_id IS NOT NULL
GROUP BY item_name, category
ORDER BY num_purchases DESC;

-- Total spend per order
SELECT order_id, SUM(price) AS total_spend
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY order_id;

-- Top 5 orders by spend
SELECT order_id, SUM(price) AS total_spend
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY order_id
ORDER BY total_spend DESC LIMIT 5;

-- Category breakdown of the highest-spend order (order 440)
SELECT category, COUNT(item_id) AS num_items
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id = 440
GROUP BY category;

-- Category breakdown of the top 5 highest-spend orders
SELECT order_id, category, COUNT(item_id) AS num_items
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY order_id, category;
