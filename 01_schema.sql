/* =====================================================================
   01_schema.sql
   Customer Engagement & RFM Segmentation Analysis
   ---------------------------------------------------------------------
   Defines the two-table schema used throughout this project:
     - dim_customer : one row per customer (demographic + engagement profile)
     - fact_orders  : one row per order (transactional grain, used for RFM)

   Target engine: PostgreSQL 13+
   ===================================================================== */

DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS dim_customer;

CREATE TABLE dim_customer (
    customer_id                     INTEGER PRIMARY KEY,
    age                              INTEGER NOT NULL,
    gender                           VARCHAR(10) NOT NULL,
    item_purchased                   VARCHAR(50),
    category                         VARCHAR(50),
    latest_order_amount_usd          NUMERIC(10, 2),
    location                        VARCHAR(50),
    size                             VARCHAR(10),
    color                            VARCHAR(30),
    season                           VARCHAR(20),
    review_rating                    NUMERIC(3, 2),
    subscription_status              BOOLEAN,
    shipping_type                    VARCHAR(20),
    discount_applied                 BOOLEAN,
    lifetime_order_count_snapshot    INTEGER,
    payment_method                   VARCHAR(30),
    frequency_of_purchases           VARCHAR(30)
);

CREATE TABLE fact_orders (
    order_id            VARCHAR(20) PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES dim_customer(customer_id),
    order_date           DATE NOT NULL,
    order_amount_usd     NUMERIC(10, 2) NOT NULL,
    item_purchased        VARCHAR(50),
    product_category      VARCHAR(50),
    payment_method        VARCHAR(30),
    discount_applied      BOOLEAN,
    shipping_type         VARCHAR(20)
);

CREATE INDEX idx_fact_orders_customer_id ON fact_orders(customer_id);
CREATE INDEX idx_fact_orders_order_date  ON fact_orders(order_date);
