# Customer Engagement & RFM Segmentation Analysis

> End-to-end customer analytics project — data cleaning, RFM scoring, SQL business querying, and Power BI dashboard design across 3,900 customers and 33,000+ transactions.

**Tech Stack:** Python · Pandas · NumPy · Matplotlib · Seaborn · PostgreSQL · Power BI

## Project Overview

This project applies **RFM (Recency, Frequency, Monetary) analysis** to segment a retail customer base and surface data-driven priorities for retention marketing, churn prevention, and CRM strategy.

The full pipeline covers data quality assessment, feature engineering, quantile-based RFM scoring, SQL-native replication of the segmentation logic, and a multi-page Power BI dashboard — mirroring the workflow an analyst would own end-to-end in a business setting.

**Key business result:** The top 20% of customers by order value generate **38.8% of total revenue**. The combined Champions + Loyal Customers segments (41% of the base) account for **over 61% of total order value** — a clear, data-backed case for concentrating retention spend on high-value segments rather than distributing it evenly.

## Repository Structure

├── README.md
├── data/
│ ├── customers.csv # Customer dimension table (3,900 rows)
│ ├── orders.csv # Order fact table (33,584 transactions)
│ ├── customer_rfm_profile.csv # Customers enriched with RFM scores & segments
│ └── generate_orders.py # Script to reconstruct transaction-level log
├── notebooks/
│ └── Customer_Engagement_RFM_Analysis.ipynb
├── sql/
│ ├── 01_schema.sql # DDL: dim_customer, fact_orders
│ ├── 02_load_data.sql # COPY scripts for loading CSVs into PostgreSQL
│ ├── 03_rfm_view.sql # SQL-native RFM scoring view (NTILE, window functions)
│ └── 04_analysis_queries.sql # 16 business-question queries across 4 sections
└── powerbi/
├── POWER_BI_BUILD_GUIDE.md # Data model, DAX measures, page layout guide
├── customer_rfm_profile.csv
└── orders.csv

## Dataset

| File                       | Description                                                                            | Rows   |
| -------------------------- | -------------------------------------------------------------------------------------- | ------ |
| `customers.csv`            | Demographics, product preferences, satisfaction rating, loyalty status, payment method | 3,900  |
| `orders.csv`               | Order date, order value, product category, shipping type, discount usage               | 33,584 |
| `customer_rfm_profile.csv` | Customers enriched with computed R/F/M scores and named segment labels                 | 3,900  |

## Methodology

### 1. Data Quality & Cleaning

- Completeness checks and referential integrity validation between customer and order tables
- Category-aware imputation for missing satisfaction ratings
- Consistent categorical formatting, type casting, and duplicate detection

### 2. Feature Engineering

- Age-based customer tenure groups
- Order cadence derived from stated purchase frequency attribute

### 3. RFM Scoring

- Computed **Recency** (days since last order), **Frequency** (order count), and **Monetary** (total spend) per customer relative to a fixed snapshot date
- Applied **quantile-based 1–5 scoring** (NTILE) rather than fixed thresholds — appropriate for right-skewed purchase distributions
- Mapped R/F/M score combinations to **8 named, actionable segments**

| Segment              | Description                                            |
| -------------------- | ------------------------------------------------------ |
| Champions            | High recency, high frequency, high spend               |
| Loyal Customers      | Consistent purchasers, strong monetary value           |
| Potential Loyalists  | Recent buyers with growing frequency                   |
| At-Risk High Value   | Previously high-value customers with declining recency |
| At-Risk Average      | Average-value customers showing disengagement          |
| New Customers        | Recent first-time buyers                               |
| Promising            | Recent but low frequency — early-stage engagement      |
| Lapsed / Hibernating | Long-inactive, low value                               |

### 4. SQL Implementation

- Replicated the full RFM segmentation natively in PostgreSQL using `NTILE()` and `PERCENT_RANK()` window functions in `vw_customer_rfm`
- Wrote 16 business-question queries (grouped across Customer Value, RFM Segments, Retention & Churn, and Payment & Shipping sections) so the analysis is reproducible directly from the warehouse

### 5. Validation & Business Interpretation

- Pareto/value-concentration check (top-20% customer contribution)
- Segment-level cross-tabulation against demographics and loyalty subscription status

### 6. Power BI Dashboard

- 4-page dashboard: Executive Overview · RFM Deep Dive · Demographics & Behavior · Customer Drillthrough
- DAX measures for top-line KPIs: total revenue, average order value, segment distribution, value concentration
- Designed for a marketing or CX audience, not a technical one

## Key Findings

- **Champions (17.1%)** and **Loyal Customers (23.6%)** together generate over **61% of total order value** — the top retention investment priority.
- **At-Risk High Value** customers (1.5% of the base) carry the highest average order value of any at-risk segment (~$860) despite growing recency gaps — a small, high-stakes win-back target list.
- **Lapsed / Hibernating** customers (20.8% of the base) contribute only **6.3% of total order value** with 146+ days average recency — better suited to low-cost automated reactivation than premium win-back spend.
- **Loyalty subscribers** show modestly higher average order value and frequency than non-subscribers — directionally consistent with the subscription program supporting engagement (causal confirmation would require a controlled test).

## Possible Extensions

- **CLV modeling** — Customer Lifetime Value prediction on top of the RFM feature set
- **Churn classifier** — Binary classifier trained on RFM + demographic features
- **A/B test design** — Validate whether the loyalty subscription program causally drives engagement vs. simply attracting already-engaged customers


##find the csv here- https://github.com/0824ATiwari/Customer-Engagement-RFM-Segmentation-Analysis/blob/main/customer_rfm_profile.csv

## Skills Demonstrated

`Data Cleaning` · `Exploratory Data Analysis` · `Feature Engineering` · `Customer Segmentation` · `RFM Analysis` · `SQL Window Functions` · `PostgreSQL` · `Python (Pandas, NumPy, Matplotlib, Seaborn)` · `Power BI` · `DAX` · `Business Intelligence` · `CRM Analytics` · `Retention Analytics` · `Data Storytelling`
