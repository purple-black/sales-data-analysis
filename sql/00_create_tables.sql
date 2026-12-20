-- Project 1: Superstore Sales Data Analysis
-- Database: sales_analysis
-- Run this file once, connected to the sales_analysis database.
-- These tables match the CSV headers, renamed to snake_case.

CREATE TABLE IF NOT EXISTS orders (
    row_id INTEGER,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    country_region VARCHAR(100),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC(12, 4),
    quantity INTEGER,
    discount NUMERIC(8, 4),
    profit NUMERIC(12, 4)
);

CREATE TABLE IF NOT EXISTS returns (
    order_id VARCHAR(30),
    returned VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS people (
    regional_manager VARCHAR(100),
    region VARCHAR(50)
);
