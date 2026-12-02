-- 01_create_table.sql
-- Creates the database and the restaurants table for the Bangalore café analysis.
-- Data is loaded from Python (see notebooks/Data_Cleaning.ipynb), not in this file.

CREATE DATABASE IF NOT EXISTS bangalore_food CHARACTER SET utf8mb4;
USE bangalore_food;

CREATE TABLE IF NOT EXISTS restaurants (
    address        VARCHAR(500),
    name           VARCHAR(200),
    online_order   VARCHAR(5),
    book_table     VARCHAR(5),
    rating         DECIMAL(2,1),
    votes          INT,
    locality       VARCHAR(100),
    rest_type      VARCHAR(100),
    cuisines       VARCHAR(300),
    cost_for_two   INT,
    listing_types  VARCHAR(100),
    is_cafe        BOOLEAN
) CHARACTER SET utf8mb4;

-- Check after loading: expect 12481 total, 716 cafes, 9475 rated
SELECT COUNT(*) AS total, SUM(is_cafe) AS cafes, COUNT(rating) AS rated
FROM restaurants;
