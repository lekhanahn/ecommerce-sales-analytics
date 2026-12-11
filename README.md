# E-Commerce Sales & Customer Analytics Dashboard

Analysis of about 100,000 orders from the public Olist Brazilian e-commerce dataset (Kaggle) using Python, MySQL and Power BI.

## Business questions
- How has revenue grown, and which categories drive it?
- Where and how often are deliveries late?
- Does late delivery hurt customer satisfaction?

## Tools
Python (Pandas, NumPy, Matplotlib, Seaborn), MySQL (joins, aggregations, window functions), Power BI (DAX measures)

## Key findings
- Delivered orders: 96,470, with total revenue of 15.42M
- Revenue grew from near zero in late 2016 to a peak in Nov 2017
- Top 10 categories earn about 62% of revenue; health_beauty leads
- 8.1% of deliveries arrive late; AL (23.9%), MA (19.7%) and PI (16.0%) are the worst states
- Average review score: [ON-TIME SCORE] on time vs [LATE SCORE] when late
- Only 3% of customers order more than once

## Project structure
- `notebooks/01_cleaning.ipynb`: cleaning, charts and export
- `sql/analysis.sql`: SQL analysis queries
- `olist_dashboard.pbix`: Power BI dashboard
- `screenshots/`: dashboard and chart images

## Dashboard
![Overview](screenshots/overview.png)
![Products](screenshots/products.png)
![Delivery](screenshots/delivery.png)

## How to run
1. Download the dataset from Kaggle and place the CSVs in `data/`
2. Run the notebook, then open the .pbix file in Power BI Desktop
