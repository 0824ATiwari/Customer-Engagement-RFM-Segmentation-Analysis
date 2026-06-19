/* =====================================================================
   02_load_data.sql
   Loads the cleaned CSV exports (produced by the Python notebook) into
   the PostgreSQL schema defined in 01_schema.sql.

   Update the file paths below to match your local environment before
   running. Run 01_schema.sql first.
   ===================================================================== */

COPY dim_customer (
    customer_id, age, gender, item_purchased, category, latest_order_amount_usd,
    location, size, color, season, review_rating, subscription_status,
    shipping_type, discount_applied, lifetime_order_count_snapshot,
    payment_method, frequency_of_purchases
)
FROM '/path/to/data/customers.csv'
DELIMITER ','
CSV HEADER;

COPY fact_orders (
    order_id, customer_id, order_date, order_amount_usd, item_purchased,
    product_category, payment_method, discount_applied, shipping_type
)
FROM '/path/to/data/orders.csv'
DELIMITER ','
CSV HEADER;

-- Sanity check row counts after load
SELECT 'dim_customer' AS table_name, COUNT(*) AS row_count FROM dim_customer
UNION ALL
SELECT 'fact_orders', COUNT(*) FROM fact_orders;
