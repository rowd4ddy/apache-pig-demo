-- =============================================================
-- SCRIPT 2: GROUP & AGGREGATE
-- Goal: Group sales by city, count orders and sum revenue,
--       sorted highest revenue first.
-- Run inside container: pig -x local scripts/aggregate_data.pig
-- =============================================================

-- Step 1: Load data
sales = LOAD 'data/sales.csv' USING PigStorage(',')
        AS (id:int, product:chararray, amount:double, city:chararray);

-- Step 2: Group all rows by city
by_city = GROUP sales BY city;

-- Step 3: Aggregate - count orders, sum revenue per city
city_stats = FOREACH by_city GENERATE
    group              AS city,
    COUNT(sales.id)    AS nb_commandes,
    SUM(sales.amount)  AS revenu_total;

-- Step 4: Sort by revenue descending
ranked = ORDER city_stats BY revenu_total DESC;

-- Step 5: Print to console
DUMP ranked;
