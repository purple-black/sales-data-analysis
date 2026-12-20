# Superstore Sales Data Analysis — SQL Scripts

These scripts belong to the `sales-data-analysis` project.

## Files

- `00_create_tables.sql` — creates the PostgreSQL tables.
- `01_exploration.sql` — initial previews, row counts and summary exploration.
- `02_data_quality.sql` — missing-value and uniqueness checks.
- `03_sales_analysis.sql` — category, customer, product, monthly and regional analysis.
- `04_joins_returns.sql` — joins, return analysis and regional-manager performance.

## How to use

1. Open pgAdmin and connect to the `sales_analysis` database.
2. Open a Query Tool.
3. Open a script in VS Code or pgAdmin.
4. Execute the queries you need.

Run `00_create_tables.sql` only if the tables do not already exist. The CSV imports are performed separately through pgAdmin's Import/Export Data feature.

## Notes

- `orders` contains product-level rows; one `order_id` can appear on multiple rows.
- Use `COUNT(DISTINCT order_id)` when counting unique orders.
- Average sales calculated with `AVG(sales)` is the average per product-level row, not per order.
- Category-level return rates can overlap because one order can contain products from multiple categories.
