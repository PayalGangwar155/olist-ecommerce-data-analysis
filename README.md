Olist E-Commerce Data Analytics & BI Project
An end-to-end e-commerce analytics pipeline built using Python, Oracle Database XE 21c (SQL Developer), and Power BI. This project processes, validates, analyzes, and visualizes order performance, revenue trends, customer reviews, and delivery efficiency across the Olist dataset.

Project Structure
e-commerce/
├── database/
│   ├── import/             # Import notes and data loading documentation
│   ├── schema/             # DDL scripts for table creation
│   └── validation/         # SQL validation and data integrity checks
├── dataset/                # Source/processed CSV datasets (orders_master.csv)
├── documentation/          # Project documentation and technical notes
├── powerbi/
│   ├── screenshots/        # Exported dashboard visuals
│   └── olist_dashboard.pbix
├── python/
│   ├── notebooks/          # Exploratory analysis notebooks
│   └── scripts/            # Data processing pipeline (pipeline.py)
├── reports/                # Generated analytical summaries and outputs
├── sql/
│   └── olist_local.sql     # Analytical SQL queries (KPIs, trends, breakdowns)
└── README.md
Key Metrics & Findings
Loaded and verified in Oracle XE 21c (ORDER_MASTER_PROCESSED table — 96,478 rows):

Total Orders: 96,478

Total Revenue: 13,221,498.1

Average Review Score: 4.16

Average Delivery Time: 12.56 days

Focus Areas:

Monthly order volume and revenue trends (Sep 2017 – Aug 2018)

Impact of late deliveries (IS_LATE) on average review scores

Geographic performance breakdowns across top states (SP, RJ, MG, RS, PR)

Tech Stack
Data Processing: Python (pipeline.py)

Database & Querying: Oracle Database XE 21c, Oracle SQL Developer

Visualization & BI: Microsoft Power BI

Workflow Summary
Data Preparation (Python): Cleaned and consolidated order records into orders_master.csv.

Database Setup & Import (Oracle SQL): Created the 20-column ORDER_MASTER_PROCESSED schema and imported all 96,478 rows via SQL Developer's Import Wizard.

Validation (SQL): Executed row-count, null/format checks, and summary verification scripts under database/validation/.

Analysis (SQL): Queried KPIs, monthly trends, delivery delays, and state-level breakdowns via sql/olist_local.sql.

Dashboarding (Power BI): Built powerbi/olist_dashboard.pbix to visualize revenue, delivery performance, and customer satisfaction metrics.

github link:
link: https://github.com/PayalGangwar155/olist-ecommerce-data-analysis.git
Author
Payal — Data Analytics Project
