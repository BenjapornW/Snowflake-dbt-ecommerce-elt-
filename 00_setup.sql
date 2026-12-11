-- =====================================================================
-- 00_setup.sql: Environment & Git Setup for Snowflake Native dbt Project
-- =====================================================================

-- 1. Account-level permissions (requires ACCOUNTADMIN)
USE ROLE ACCOUNTADMIN;

GRANT EXECUTE TASK ON ACCOUNT TO ROLE SYSADMIN;
GRANT CREATE INTEGRATION ON ACCOUNT TO ROLE SYSADMIN;

-- 2. Create Warehouse, Database, and Schemas as SYSADMIN
USE ROLE SYSADMIN;

CREATE WAREHOUSE IF NOT EXISTS ECOMMERCE_WH
  WAREHOUSE_SIZE = XSMALL
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE
  INITIALLY_SUSPENDED = TRUE;

CREATE DATABASE IF NOT EXISTS ECOMMERCE_DB;
-- stores Git secrets & dbt project object
CREATE SCHEMA IF NOT EXISTS ECOMMERCE_DB.DEV;           -- dbt target: dev
CREATE SCHEMA IF NOT EXISTS ECOMMERCE_DB.PROD;          -- dbt target: prod

USE WAREHOUSE ECOMMERCE_WH;
USE SCHEMA ECOMMERCE_DB.DEV;


