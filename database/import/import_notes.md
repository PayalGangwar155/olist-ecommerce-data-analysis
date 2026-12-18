# Data Import Notes

## Overview
The processed dataset `dataset/processed/orders_master.csv` was imported into the Oracle XE 21c database using the **SQL Developer Import Wizard**.

## Import Details
- **Source File:** `dataset/processed/orders_master.csv`
- **Target Table:** `ORDER_MASTER_PROCESSED`
- **Database:** Oracle XE 21c
- **Tool Used:** Oracle SQL Developer (Import Data Wizard)
- **Verified Row Count:** `96,478` rows

## Post-Import Verification
After the import completed, the data was verified using the validation script located at `database/validation/01_validation.sql` (checking total row count and inspecting the first 5 sample rows).