-- =============================================================
-- SCRIPT 1: LOAD & FILTER
-- Goal: Load sales data, keep only transactions above 500 MAD,
--       and project only the useful columns.
-- Run inside container: pig -x local scripts/filter_data.pig
-- =============================================================

-- Step 1: Load the raw CSV
sales = LOAD 'data/sales.csv' USING PigStorage(',')
        AS (id:int, product:chararray, amount:double, city:chararray);

-- Step 2: Filter - keep only high-value transactions
high_value = FILTER sales BY amount > 500;

-- Step 3: Project - select only the columns we need
result = FOREACH high_value GENERATE
    product AS product,
    amount  AS amount,
    city    AS city;

-- Step 4: Print to console
DUMP result;
