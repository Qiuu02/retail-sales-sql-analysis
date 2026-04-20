# Retail Sales Data Analysis with Python and SQL

This project presents an end-to-end retail sales analysis workflow using Python and SQL. It covers data cleaning, feature engineering, loading cleaned data into relational databases, and solving business questions through SQL analysis.

## Project Objectives

This project explores the following business questions:
- What are the most frequently used payment methods?
- Which product categories perform best across branches?
- What are the busiest sales periods during the day and week?
- Which categories generate the highest profit?
- How do branch-level sales patterns differ over time?

## Dataset

The project uses a public retail transaction dataset containing fields such as:
- branch
- city
- category
- unit price
- quantity
- payment method
- rating
- date and time
- profit margin

Files used in this project:
- `data/raw/retail_sales_raw.csv`
- `data/processed/retail_sales_cleaned.csv`

## Tech Stack

- Python
- pandas
- SQLAlchemy
- MySQL
- PostgreSQL
- Jupyter Notebook

## Project Workflow

1. Load raw retail transaction data
2. Inspect data structure and quality
3. Clean duplicates, missing values, and inconsistent formats
4. Create derived analytical fields
5. Export cleaned data
6. Load cleaned data into MySQL and PostgreSQL
7. Run SQL queries to answer business questions
8. Summarize findings

## Repository Structure

```text
retail-sales-sql-analysis/
│
├── data/
│   ├── raw/
│   │   └── retail_sales_raw.csv
│   └── processed/
│       └── retail_sales_cleaned.csv
│
├── docs/
│   ├── business_questions.pdf
│   ├── data_pipeline.png
│   └── project_overview.png
│
├── notebooks/
│   └── retail_sales_analysis.ipynb
│
├── sql/
│   ├── mysql_queries.sql
│   └── postgres_queries.sql
│
├── .gitignore
├── README.md
└── requirements.txt