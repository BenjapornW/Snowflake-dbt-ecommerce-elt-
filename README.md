# End-to-End Snowflake Native dbt E-Commerce ELT Pipeline
![E-Commerce Project Cover](https://github.com/BenjapornW/ecommerce-project-cover-floating.png)


An **end-to-end** data engineering and analytics project built from scratch natively inside **Snowflake**—taking raw e-commerce records through dbt Core transformations, automated Snowflake Task scheduling, and an interactive Snowsight BI dashboard with zero external infrastructure.
## Dashboard Preview

![E-Commerce Customer Analytics Dashboard](https://github.com/BenjapornW/Snowflake-dbt-ecommerce-elt-/blob/main/e-commerce-cust-dashboard.png)

## Architecture & Data Flow

![Snowflake Native dbt E-Commerce ELT Architecture](https://github.com/BenjapornW/Snowflake-dbt-ecommerce-elt-/blob/main/ecommerce-elt-architecture.svg)

## What This Project Does

1. **Infrastructure & Git Setup (`build_steps/00_setup.sql`):** Configures Snowflake roles (`ACCOUNTADMIN` / `SYSADMIN`), provisions the `ECOMMERCE_WH` virtual warehouse, creates `ECOMMERCE_DB` with isolated `DEV` and `PROD` schemas, and connects this GitHub repository directly to Snowsight Workspaces.
2. **Raw Data Ingestion:** Reads raw e-commerce tables (`CUSTOMER`, `ORDERS`, `LINEITEM`) directly from Snowflake's built-in `SNOWFLAKE_SAMPLE_DATA.TPCH_SF1` database.
3. **Data Cleaning (`Staging / Silver`):** Standardizes and renames raw columns into three physical tables (`SILVER_CUSTOMER`, `SILVER_ORDERS`, `SILVER_LINE_ITEMS`).
4. **Business Aggregation (`Mart / Golden`):** Joins the silver tables into `GOLDEN_MODEL` to calculate `total_orders` and `net_revenue` for every customer across market segments.
5. **Deployment & Automation:** Deploys the dbt project as a native Snowflake schema-level object (`ECOMMERCE_DB.PROD.ECOMMERCE_DBT_PROJECT`) and schedules automated production refreshes via a Snowflake Task (`RUN_ECOMMERCE_DBT_TASK`).
6. **Interactive BI Visualization (`ecommerce_customer_analytics.dash`):** Connects directly to `ECOMMERCE_DB.PROD.GOLDEN_MODEL` to display executive KPI scorecards, monthly revenue trends, segment breakdowns, top customers, and an interactive `Market Segment` filter.

---

## Architecture & Data Flow

```text
SNOWFLAKE_SAMPLE_DATA.TPCH_SF1 (customer, orders, lineitem)
       │
       ▼
Staging / Silver Tables (silver_customer, silver_orders, silver_line_items)
       │
       ▼
Mart / Golden Table (golden_model)  ◄── Automated via RUN_ECOMMERCE_DBT_TASK
       │
       ▼
Snowsight Dashboard (ecommerce_customer_analytics.dash)
```

---

## Project Structure

```text
Snowflake-dbt-ecommerce-elt-/
├── build_steps/
│   └── 00_setup.sql                      # Warehouse, database, schemas & role privileges
├── models/
│   ├── staging/
│   │   ├── sources.yml                   # Source definitions (SNOWFLAKE_SAMPLE_DATA.TPCH_SF1)
│   │   ├── silver_customer.sql           # Cleansed customer attributes
│   │   ├── silver_orders.sql             # Cleansed order headers
│   │   └── silver_line_items.sql         # Cleansed line-item quantities, prices & discounts
│   └── marts/
│       └── golden_model.sql              # Customer-level order counts & net revenue mart
├── dbt_project.yml                       # dbt Core project config (models materialized as tables)
├── profiles.yml                          # Snowflake dev & prod target environment configs
├── ecommerce_customer_analytics.dash     # Interactive Snowsight dashboard with segment filtering
└── README.md
```

---

## How to Reproduce

### 1. Environment Setup
Run `build_steps/00_setup.sql` in a Snowflake worksheet to grant task/integration privileges, enable secondary roles, and create `ECOMMERCE_WH` and `ECOMMERCE_DB` (`DEV` and `PROD` schemas).

### 2. Develop & Test in Snowsight Workspaces
1. Connect this GitHub repository to **Projects > Workspaces** in Snowsight.
2. Select the **`dev`** target profile and click **Run** to build and inspect the DAG and tables inside `ECOMMERCE_DB.DEV`.

### 3. Deploy & Schedule Production Runs
1. Deploy the Workspace as **`ECOMMERCE_DB.PROD.ECOMMERCE_DBT_PROJECT`** with default target **`prod`**.
2. Create and resume the Snowflake Task **`RUN_ECOMMERCE_DBT_TASK`** on `ECOMMERCE_WH` to run `dbt run --target prod` on a recurring schedule and monitor executions under **Run History**.

### 4. Explore the Dashboard
Open **`ecommerce_customer_analytics.dash`** in Snowsight using `SYSADMIN` and `ECOMMERCE_WH` to view live KPIs (`Total Net Revenue`, `Total Orders`, `Total Active Customers`), revenue trends, and filter metrics by `Market Segment`.


