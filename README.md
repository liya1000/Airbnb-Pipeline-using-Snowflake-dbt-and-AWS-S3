# Airbnb Pipeline using Snowflake, dbt, and AWS S3

An end-to-end data pipeline project transforming raw Airbnb data into an analytics-ready dimensional model using AWS S3, Snowflake, and dbt.

## Key Features

- **Decoupled Cloud Ingestion:** Automated data landing from AWS S3 to Snowflake.
- **Warehouse Storage Optimization:** Uses ephemeral models for intermediate transformation logic.
- **Historical Accuracy:** Tracks changes via dbt Snapshots (SCD Type 2).
- **Scalable Processing:** Utilizes dbt Incremental Models for high-volume data.
- **Flexible BI Consumption:** Features a Gold layer with a Star Schema and One Big Table (OBT).


## Overview

The solution combines:

The solution combines:

- AWS S3 for raw data storage
- Snowflake for cloud data warehousing
- dbt for transformation, testing, and modeling
  - incremental models
  - ephemeral models
  - SCD Type 2 snapshots
  - star schema & One Big Table (OBT) data modeling
  - custom macros
  - testing and documentation
- Git for version control
- Python
  
## Architecture

The pipeline typically follows this flow:

1. Raw source CSV files (`bookings.csv`, `hosts.csv`, `listings.csv`) are uploaded to **Amazon S3**.
2. A **Snowflake External Stage** (`snowstage`) connects to S3 and loads the raw files into Snowflake landing tables (`BOOKINGS`, `HOSTS`, `LISTINGS`).
3. **dbt models** read from the raw landing tables and transform the data across curated Medallion layers:
   - **Bronze:** Ingests and standardizes raw source tables (`BOOKINGS`, `HOSTS`, `LISTINGS`) into dbt models.
   - **Silver:** Cleans, validates, and enriches data using **incremental models**, **SCD Type 2 snapshots**, and **ephemeral models** for lightweight intermediate transformations.
   - **Gold:** Produces a denormalized **One Big Table (OBT)** alongside **Fact and Dimension tables (Star Schema)** for reporting, analytics, and downstream dashboards.

```text
AWS S3 --> Snowflake Landing --> dbt (Bronze -> Silver [Ephemeral] -> Gold [OBT & Star Schema]) --> Analytics & Dashboards
```

## Repository Structure

```text
.
├── README.md
├── dbt/
│   ├── models/
│   ├── snapshots/
│   ├── seeds/
│   ├── analyses/
│   └── macros/
├── scripts/
├── data/
├── warehouse/
├── .gitignore
└── requirements.txt
```

## Setup

1. Clone the repository
   ```bash
   git clone https://github.com/liya1000/Airbnb-Pipeline-using-Snowflake-dbt-and-AWS-S3.git
   cd Airbnb-Pipeline-using-Snowflake-dbt-and-AWS-S3
   ```

2. Create a virtual environment (optional but recommended)
   ```bash
   python -m venv .venv
   source .venv/bin/activate
   ```

3. Install dependencies
   ```bash
   pip install -r requirements.txt
   ```

4. Configure your Snowflake and AWS credentials
   - Set environment variables or update the relevant configuration files
   - Ensure your Snowflake role, warehouse, database, and schema are properly set

5. Run dbt models
   ```bash
   dbt deps
   dbt debug
   dbt run
   ```

6. Execute tests
   ```bash
   dbt test
   ```
## Use Cases

This pipeline can support:

- Occupancy and revenue analysis
- Listing performance reporting
- Host behavior analysis
- Forecasting and trend monitoring


