# Airbnb Pipeline using Snowflake, dbt, and AWS S3

This project implements an end-to-end data pipeline for Airbnb-style listing and booking data using modern cloud data engineering tools. It ingests raw data from Amazon S3, stages it in Snowflake, transforms it with dbt, and produces analytics-ready datasets for reporting and downstream analysis.

## Overview

The goal of this repository is to demonstrate how to build a scalable and maintainable data pipeline in the cloud. The solution combines:

- AWS S3 for raw data storage
- Snowflake for cloud data warehousing
- dbt for transformation, testing, and modeling
- SQL for business logic and analytics
- CI/CD-friendly project structure for reproducible development

## Architecture

The pipeline typically follows this flow:

1. Raw source files are uploaded to Amazon S3.
2. Snowflake external or staged data loads the files into landing tables.
3. dbt models clean, validate, and transform the raw data into curated layers.
4. Final models are used for reporting, analytics, and downstream dashboards.

```text
AWS S3 --> Snowflake Staging --> dbt Models --> Analytics Tables / Reporting
```

## Key Features

- Cloud-native data ingestion using S3 and Snowflake
- Modular dbt transformation layer
- Data quality checks and testing with dbt
- Repeatable setup for local or cloud-based development
- Clear separation between raw, staging, and curated data models

## Tech Stack

- Python
- SQL
- dbt
- Snowflake
- Amazon S3
- Git / GitHub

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

> Note: The exact structure may vary depending on your project setup and deployment workflow.

## Prerequisites

Before running this project, make sure you have:

- An AWS account with access to S3
- A Snowflake account and warehouse configured
- dbt installed locally
- Python 3.x
- Access to Git and GitHub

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

## Data Model

This project is designed around common Airbnb-style entities such as:

- Listings
- Hosts
- Reviews
- Bookings / reservations
- Calendar availability
- Neighborhood and location metadata

These entities are typically transformed into a star or dimensional schema for reporting and analysis.

## Use Cases

This pipeline can support:

- Occupancy and revenue analysis
- Listing performance reporting
- Geographic and market comparison
- Host behavior analysis
- Forecasting and trend monitoring

## Best Practices

- Keep raw, staging, and marts logically separated
- Apply dbt tests for data quality
- Document model purpose and assumptions
- Version control all SQL and configuration changes
- Use dedicated roles and least-privilege access in Snowflake and AWS

## License

This project does not include an explicit license in the repository yet. If you plan to share or distribute it publicly, consider adding an appropriate open-source license such as MIT or Apache 2.0.

## Contributing

Contributions are welcome. To contribute:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Open a pull request with a clear summary of the update

## Contact

For questions or collaboration, contact the repository maintainer or open an issue in the GitHub repository.
