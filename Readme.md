# Supermarket Sales Analysis – End-to-End Data Analytics Project

## Project Overview

This project focuses on analysing supermarket sales data using four major data analytics tools: Microsoft Excel, SQL, Power BI, and Python.

The objective is to transform raw sales data into meaningful business insights through data cleaning, data exploration, statistical analysis, and interactive dashboard development.

The project follows an end-to-end data analytics workflow, starting from raw data preparation and ending with business insights and reporting.

## Dataset Description

The dataset contains 1,000 supermarket transactions across three cities and six product lines.

**Dataset Details:**
- Total Records: 1,000
- Total Columns: 17
- Cities: Yangon, Mandalay, and Naypyitaw
- Product Lines: 6
- Data Type: Retail / Supermarket Sales

**Key Columns:**
- Invoice ID
- Branch
- City
- Customer Type
- Gender
- Product Line
- Unit Price
- Quantity
- Tax 5%
- Total
- Date
- Time
- Payment
- COGS
- Gross Income
- Gross Margin Percentage
- Rating

## Tools & Technologies Used

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, Pivot Tables, and Dashboard Development |
| SQL | Data querying, aggregation, joins, and business analysis |
| Power BI | Interactive dashboards, data modelling, and DAX measures |
| Python | Exploratory Data Analysis, statistical analysis, and automation |

**Python Libraries:**
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy

## Project Structure

```text
├── Excel/
│   └── Supermarket_Sales_Analysis.xlsx
│
├── SQL/
│   ├── sql_dataset.sql
│   └── sales_model.mwb
│
├── PowerBi/
│   ├── power bi.pbix
│   └── PowerBi_dashboard_recording.mp4
│
├── Python/
│   └── Supermarket_Sales_Analysis_Python.ipynb
│
├── dataset/
│   └── supermarket_sales.csv
│
├── Screenshots/
│   ├── Excel_Dashboard.png
│   ├── PowerBI_Executive_Overview.png
│   ├── PowerBI_Product_Analysis.png
│   ├── Python_Correlation_Heatmap.png
│   ├── Python_Monthly_Trend.png
│   └── Python_Revenue_Analysis.png
│
└── README.md
```

## Project Workflow

### 1. Microsoft Excel – Data Cleaning & Dashboard

- Performed initial data inspection and cleaning.
- Used Excel formulas and functions for data preparation.
- Created Pivot Tables for business analysis.
- Developed an interactive sales dashboard.
- Analysed sales performance across product lines, cities, and customer segments.

### 2. SQL – Data Analysis

- Explored the supermarket sales database.
- Performed filtering, sorting, and aggregation.
- Used GROUP BY and HAVING clauses.
- Applied JOIN operations.
- Practised subqueries and window functions.
- Answered business-related questions using SQL queries.

### 3. Power BI – Interactive Dashboard

- Imported and transformed data using Power Query.
- Created DAX measures for key performance indicators.
- Developed KPI cards for:
  - Total Revenue
  - Total Transactions
  - Average Sales
  - Total Quantity
  - Total Gross Income
- Created visualizations for monthly sales trends, city-wise revenue, payment methods, and product line performance.
- Developed interactive dashboards with slicers and filters.

### 4. Python – Exploratory Data Analysis (EDA)

- Conducted data quality assessment.
- Checked missing values and duplicate records.
- Identified potential outliers using the IQR method.
- Performed advanced Pandas operations:
  - GroupBy and Aggregation
  - Pivot Tables
  - Transform
  - Apply
- Conducted statistical analysis:
  - Correlation Analysis
  - Independent Samples T-Test
  - One-Way ANOVA
- Created visualizations using Matplotlib and Seaborn.
- Developed an automated business reporting function.

## Key Business Insights

### Overall Sales Performance

| Metric | Result |
|---|---:|
| Total Revenue | 322,966.75 |
| Total Transactions | 1,000 |
| Average Transaction Value | 322.97 |
| Total Quantity Sold | 5,510 |
| Average Customer Rating | 6.97 |

### Product Line Performance

- Food and Beverages generated the highest revenue of 56,144.84.
- Health and Beauty recorded the lowest revenue of 49,193.74.
- Electronic Accessories recorded the highest quantity sold with 971 units.
- Home and Lifestyle had the highest average transaction value of 336.64.

### City-wise Performance

- Naypyitaw generated the highest overall revenue of 110,568.71.
- Yangon generated 106,200.37.
- Mandalay generated 106,197.67.

### Customer Behaviour & Statistical Findings

- Female customers had an average transaction value of 335.10.
- Male customers had an average transaction value of 310.79.
- An independent samples t-test returned a p-value of 0.1181, indicating no statistically significant difference at the 5% significance level.
- One-way ANOVA returned a p-value of 0.7461, indicating no statistically significant difference in average customer ratings across product lines.

### Outlier Analysis

- Identified 9 potential outliers using the IQR method.
- Further investigation showed that these transactions involved maximum purchase quantities and relatively high unit prices.
- These records were retained because they appeared to be valid transactions rather than data errors.

## Dashboard & Visualization Preview

This section showcases the dashboards and visualizations developed during the project.

### 1. Excel Sales Dashboard

![Excel Dashboard](Screenshots/Excel_Dashboard.png)

Created an interactive Excel dashboard using Pivot Tables, formulas, and data analysis to explore sales performance across cities, product lines, and customer segments.

### 2. Power BI – Executive Overview

![Power BI Executive Overview](Screenshots/PowerBI_Executive_Overview.png)

The executive dashboard presents key performance indicators, monthly revenue trends, city-wise sales, payment methods, and product line performance.

### 3. Power BI – Product Analysis

![Power BI Product Analysis](Screenshots/PowerBI_Product_Analysis.png)

This page explores gross income, quantity sold, and product line performance across different branches and customer types.

### 4. Python – Correlation Analysis

![Python Correlation Heatmap](Screenshots/Python_Correlation_Heatmap.png)

The correlation analysis explores relationships between transaction value, quantity, unit price, customer ratings, and gross income.

### 5. Python – Revenue Analysis

![Python Revenue Analysis](Screenshots/Python_Revenue_Analysis.png)

Revenue distribution across product lines was visualized to identify the highest and lowest revenue-generating categories.

### 6. Python – Monthly Sales Trend

![Python Monthly Sales Trend](Screenshots/Python_Monthly_Trend.png)

Monthly revenue was analysed to understand changes in sales performance over the observation period.

## Power BI Dashboard Walkthrough

Watch the dashboard walkthrough to explore the interactive dashboard, including the Executive Overview and Product Analysis pages.

[▶️ Watch Power BI Dashboard Walkthrough](PowerBi/PowerBi_dashboard_recording.mp4)

## Project Outcomes

Through this project, I gained practical experience in:

- Data cleaning and preparation.
- SQL-based data analysis.
- Advanced Excel analytics.
- Power BI dashboard development and DAX.
- Python-based exploratory data analysis.
- Statistical hypothesis testing.
- Data visualization and business reporting.
- Translating raw data into actionable business insights.

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Excel, SQL, Power BI, and Python.

By applying these tools to a common retail dataset, the project showcases the ability to clean, analyse, visualize, and interpret business data to support data-driven decision-making.

---

**Project Category:** Data Analytics / Business Intelligence

**Tools:** Excel | SQL | Power BI | Python

**GitHub Repository:** [Supermarket Sales Analysis](https://github.com/mdmuzzammil2003/Supermarket-Sales-Analysis)