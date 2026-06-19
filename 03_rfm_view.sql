/* =====================================================================
   03_rfm_view.sql
   Builds a reusable RFM (Recency, Frequency, Monetary) view directly in
   the database, so RFM segmentation can be queried by any downstream
   tool (Power BI, ad-hoc analysis, other notebooks) without recomputing
   it in Python every time.
   ===================================================================== */

DROP VIEW IF EXISTS vw_customer_rfm;

CREATE VIEW vw_customer_rfm AS
WITH snapshot AS (
    SELECT (MAX(order_date) + INTERVAL '1 day')::date AS snapshot_date
    FROM fact_orders
),
rfm_raw AS (
    SELECT
        o.customer_id,
        (SELECT snapshot_date FROM snapshot) - MAX(o.order_date) AS recency_days,
        COUNT(o.order_id)                                         AS frequency,
        SUM(o.order_amount_usd)                                   AS monetary_usd
    FROM fact_orders o
    GROUP BY o.customer_id
),
rfm_scored AS (
    SELECT
        customer_id,
        recency_days,
        frequency,
        monetary_usd,
        -- Recency is scored in reverse: fewer days since last order = higher score
        6 - NTILE(5) OVER (ORDER BY recency_days)               AS r_score,
        NTILE(5) OVER (ORDER BY frequency)                       AS f_score,
        NTILE(5) OVER (ORDER BY monetary_usd)                     AS m_score
    FROM rfm_raw
)
SELECT
    customer_id,
    recency_days,
    frequency,
    monetary_usd,
    r_score,
    f_score,
    m_score,
    (r_score + f_score + m_score)                                 AS rfm_total_score,
    CONCAT(r_score, f_score, m_score)                              AS rfm_score_code,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 3 AND m_score >= 3 THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score <= 2                  THEN 'New / Recent Customers'
        WHEN r_score >= 3 AND f_score <= 2 AND m_score <= 2  THEN 'Promising'
        WHEN r_score <= 2 AND f_score >= 4 AND m_score >= 4  THEN 'At-Risk High Value'
        WHEN r_score <= 2 AND f_score >= 3                  THEN 'At-Risk Customers'
        WHEN r_score <= 2 AND f_score <= 2 AND m_score <= 2  THEN 'Lapsed / Hibernating'
        ELSE 'Needs Attention'
    END                                                            AS customer_segment
FROM rfm_scored;

-- Quick validation: segment distribution
SELECT customer_segment, COUNT(*) AS customer_count
FROM vw_customer_rfm
GROUP BY customer_segment
ORDER BY customer_count DESC;
