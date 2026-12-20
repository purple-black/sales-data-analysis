# Sales Data Analysis & Power BI Dashboard

An end-to-end sales data analysis project using **PostgreSQL, Python, and Power BI** to explore sales performance, profitability, customer trends, regional performance, and product returns.

## Project Overview

This project analyzes the Sample Superstore dataset to identify business trends and generate insights from sales data.

The workflow covers:
- Data exploration and quality checks using SQL.
- Data analysis and visualization using Python.
- Data preparation and export for Power BI.
- Interactive dashboard development using Power BI and DAX.

## Tools & Technologies

- **Database:** PostgreSQL
- **Programming:** Python
- **Python Libraries:** Pandas, NumPy, Matplotlib, Seaborn
- **Business Intelligence:** Power BI, DAX
- **Development Tools:** VS Code, Jupyter Notebook, Git, GitHub

## Project Structure

```text
sales-data-analysis/
│
├── images/
│   └── dashboard_preview.png
│
├── powerbi/
│   └── sales_performance_dashboard.pbix
│
├── python/
│   ├── sales_analysis.ipynb
│   └── requirements.txt
│
├── sql/
│   ├── 00_create_tables.sql
│   ├── 01_exploration.sql
│   ├── 02_data_quality.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_joins_returns.sql
│   └── README.md
│
├── .gitignore
└── README.md
```

## Analysis Workflow

### 1. SQL – Data Exploration and Analysis

Used PostgreSQL to:
- Explore dataset structure and record counts.
- Identify duplicate records and check missing values.
- Analyze sales and profit by category and region.
- Identify top customers and loss-making products.
- Join orders with returns and regional manager information.
- Calculate business metrics using aggregations and joins.

### 2. Python – Exploratory Data Analysis

Used Pandas and NumPy for data preparation and analysis.

Created visualizations using Matplotlib and Seaborn to understand:
- Monthly sales and profit trends.
- Category-wise performance.
- Regional profitability.
- Customer sales performance.
- Product-level losses and returns.

### 3. Power BI – Interactive Dashboard

Built an interactive dashboard with:
- Total Sales, Total Profit, Total Orders, and Total Customers KPIs.
- Profit Margin and Return Rate measures.
- Monthly sales trend.
- Category-wise performance.
- Regional profitability.
- Return distribution.
- Top 10 customers by sales.
- Date, region, and category slicers.

## Dashboard Preview

![Sales Performance Dashboard](images/dashboard_preview.png)

The complete Power BI report is available here:

`powerbi/sales_performance_dashboard.pbix`

## Key Business Insights

The analysis identified the following findings:

| Metric | Result |
|---|---:|
| Total Sales | 2,326,534.35 |
| Total Profit | 292,296.81 |
| Total Orders | 5,111 |
| Total Product Records | 10,194 |
| Returned Orders | 296 |
| Return Rate | 5.79% |

### Category Performance

- **Technology** generated the highest sales and profit.
- **Furniture** had a significantly lower profit margin compared with the other categories.
- Office Supplies maintained a profit margin close to Technology.

### Regional Performance

- The West region recorded the highest sales and profit.
- The East region was the second-highest contributor to sales.
- The Central region had the lowest profit margin among the four regions.

### Additional Findings

- Analyzed monthly sales trends across the dataset.
- Identified high-value customers and loss-making products.
- Examined returned orders to understand return patterns.

## How to Explore the Project

### SQL Analysis

1. Install PostgreSQL.
2. Create a database named `sales_analysis`.
3. Place the source CSV files in the `data/` directory.
4. Run the SQL scripts in the `sql/` folder in numerical order.

### Python Analysis

1. Create and activate a Python virtual environment.
2. Install the required libraries:

```bash
pip install -r python/requirements.txt
```

3. Open `python/sales_analysis.ipynb` in VS Code or Jupyter Notebook.
4. Update the file paths if your dataset is stored elsewhere.
5. Run the notebook cells to reproduce the analysis.

### Power BI Dashboard

Open `powerbi/sales_performance_dashboard.pbix` using Power BI Desktop to explore the interactive report.

## Dataset

The project uses the Sample Superstore dataset containing order, customer, product, regional, and return information.

The original CSV files are not included in this repository. Add the dataset files locally before running the SQL scripts and Python notebook.

---

**Project Focus:** SQL Analysis | Data Cleaning | Exploratory Data Analysis | Data Visualization | Business Intelligence