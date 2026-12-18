# E-Commerce Sales Data Analysis

A beginner-friendly end-to-end data analytics portfolio project using **Python, Pandas, Matplotlib and SQL**.

## Project objective
Explore order-level e-commerce sales data to understand revenue trends, product/category performance, customer activity and geographic patterns.

## Dataset note
`data/ecommerce_sales.csv` is a **synthetic practice dataset created for this portfolio project**. It does not represent real customers, a real company, or actual business transactions. Do not present the generated results as real-world company findings.

## Tools
- Python 3
- Pandas
- Matplotlib
- Jupyter Notebook
- SQL (SQLite-compatible queries)

## Repository structure
```text
ecommerce-sales-analysis-harshraj/
├── data/
│   └── ecommerce_sales.csv
├── notebooks/
│   └── ecommerce_sales_analysis.ipynb
├── sql/
│   └── sales_analysis.sql
├── outputs/
├── requirements.txt
└── README.md
```

## How to run
1. Install Python 3.10+.
2. Install dependencies: `pip install -r requirements.txt`
3. Start Jupyter: `jupyter notebook`
4. Open `notebooks/ecommerce_sales_analysis.ipynb` and run all cells.

## Key questions
1. What is total revenue after discount?
2. Which month has the highest revenue?
3. Which category and products contribute most?
4. Which states generate the most revenue?
5. How many unique customers placed orders?
6. What is the average order value?

## Revenue definition
For this project:
`revenue = unit_price * quantity * (1 - discount_pct)`

## SQL
The SQL file contains SQLite-compatible examples. Import the CSV into a table named `sales` before running the queries.

## Next improvements
- Add a Power BI dashboard.
- Add data quality checks and tests.
- Compare monthly performance year-over-year when multiple years of data are available.
