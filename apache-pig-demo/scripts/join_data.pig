-- =============================================================
-- SCRIPT 3: JOIN (Data Enrichment)
-- Goal: Join sales with the product catalog to add a category
--       column to every transaction. Classic ETL pattern.
-- Run inside container: pig -x local scripts/join_data.pig
-- =============================================================

-- Step 1: Load both datasets
sales = LOAD 'data/sales.csv' USING PigStorage(',')
        AS (id:int, product:chararray, amount:double, city:chararray);

catalog = LOAD 'data/catalog.csv' USING PigStorage(',')
          AS (product:chararray, category:chararray);

-- Step 2: Inner join on product name
enriched = JOIN sales BY product, catalog BY product;

-- Step 3: Select fields, disambiguate with table::field
final = FOREACH enriched GENERATE
    sales::id          AS id,
    sales::product     AS product,
    catalog::category  AS category,
    sales::amount      AS amount,
    sales::city         AS city;

-- Step 4: Print to console
DUMP final;
