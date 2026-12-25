# Restaurant Orders Analysis (SQL)

A MySQL project analysing three months of orders at a restaurant (January to March 2023), to find out which menu items sell best and what the highest-spending customers order.

## Key findings

- **Volume:** the restaurant took 5,370 orders, covering 12,234 order lines.
- **Most ordered:** Hamburger (622), Edamame (620) and Korean Beef Bowl (588).
- **Least ordered:** Chicken Tacos (123), Potstickers (205) and Cheese Lasagna (207).
- **Large orders:** only 20 orders had more than 12 items.
- **Top spenders:** the five highest-value orders ranged from $185.10 to $192.15. Italian was the most ordered category in them, at 26 of 69 items (38%), compared with 24% across all orders.

## What this suggests

- Keep a strong Italian range, as it features heavily in the highest-value orders. Five orders is a small sample, so this should be checked against more high-spend orders.
- Review Chicken Tacos, the least ordered item by a clear margin.

## Questions answered

1. What dates does the data cover, and how many orders were placed?
2. Which orders had the most items?
3. Which menu items are ordered most and least?
4. Which orders had the highest spend, and what did they include?

## SQL skills used

Joins, aggregate functions, `GROUP BY`, `HAVING`, subqueries, sorting and filtering

## Data note

137 order lines have no menu item recorded. They are excluded from the item rankings and add nothing to order spend.

## Files

- `create_restaurant_db.sql`: builds the database and loads the data (run this first)
- `restaurant_analysis.sql`: the analysis queries

## Data source

Restaurant Orders practice dataset from Maven Analytics.
