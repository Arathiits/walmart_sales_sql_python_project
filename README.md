# Walmart Sales & Profitability Analysis (Python + MySQL)

## Overview
<img width="2752" height="1536" alt="Walmart_workflow" src="https://github.com/user-attachments/assets/991f3523-b231-47b3-9442-72d0453743ae" />


An end-to-end retail data analysis project examining **10,000+ Walmart sales transactions** across 100 branches and 98 cities (2019–2023). The project uses **Python** for data cleaning, validation, and database ingestion, combined with **MySQL** to answer business questions around branch performance, category profitability, payment habits, shopping shifts, and year-over-year revenue changes.

## Tech Stack
- **Python (VS Code / Jupyter Notebook):** `pandas`, `sqlalchemy`, `pymysql`
- **Database & SQL Analysis:** MySQL, MySQL Workbench

## Workflow
1. **Data Exploration & Cleaning (`project.ipynb`)**
   - Loaded the raw Kaggle dataset (`10,051` rows, `11` columns) into Pandas.
   - Removed **51 duplicate entries** and **31 rows with missing price/quantity values**, resulting in **9,969 clean transactions**.
   - Cleaned `$` formatting from `unit_price`, converted numeric columns to the proper data types, and engineered a `total` revenue column (`unit_price * quantity`).
   - Exported the cleaned dataset to CSV (`walmart_cleaned_data.csv`) and loaded it directly into a MySQL database using `SQLAlchemy` and `PyMySQL`.

2. **SQL Business Analysis (`walmart_queries.sql`)**
   - Answered 9 business questions using aggregations, `CASE` statements, date/time parsing, window functions (`RANK()`), and Common Table Expressions (`CTEs`):
     1. Transaction volume and items sold by payment method
     2. Highest-rated product category in each branch
     3. Busiest day of the week per branch
     4. Total quantity sold per payment method
     5. Minimum, maximum, and average category ratings by city
     6. Total revenue and total profit ranked by category
     7. Most preferred payment method per branch
     8. Invoice volume across Morning, Afternoon, and Evening shifts
     9. Top 5 branches with the steepest YoY revenue decline (2022 vs. 2023)

## Key Findings
- **Sales Scale:** The 9,969 cleaned transactions generated **$1.21M** in total revenue across 100 branches.
- **Top Revenue & Profit Drivers:** *Fashion accessories* ($489.5K revenue / $192.3K profit) and *Home and lifestyle* ($489.3K revenue / $192.2K profit) generate over **80%** of total revenue.
- **Payment Preferences:** *Credit card* leads transaction volume (4,256 transactions; 9,567 items sold), followed by *Ewallet* (3,881 transactions; 8,932 items sold), while *Cash* makes up the smallest share (1,832 transactions; 4,984 items sold).
- **Peak Store Hours:** Nearly half of all invoices happen during the **Afternoon** shift (12:00 PM – 5:59 PM, 4,636 invoices), compared to Evening (3,246) and Morning (2,087).
- **YoY Revenue Declines (2022 → 2023):** Branch `WALM045` recorded the steepest drop (-62.62%), followed by `WALM047` (-58.58%) and `WALM098` (-57.89%).

## Repository Structure
```text
├── Walmart.csv                  # Raw Kaggle dataset
├── walmart_cleaned_data.csv     # Cleaned dataset generated from Python
├── project.ipynb                # Data cleaning & MySQL ingestion notebook
├── walmart_queries.sql          # MySQL business analysis queries (Q1–Q9)
├── requirements.txt             # Python dependencies
└── README.md                    # Project documentation
```

## How to Run Locally
1. **Clone the repository**
   ```bash
 git clone https://github.com/Arathiits/walmart_sales_sql_python_project.git
cd walmart_sales_sql_python_project
   ```
2. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```
3. **Load data into MySQL**
   - Create a database in MySQL Workbench (for example, `CREATE DATABASE walmart_db;`).
   - Update the MySQL connection credentials inside `project.ipynb` and run all cells to clean the dataset and load the `walmart` table.
4. **Run the SQL queries**
   - Open `walmart_queries.sql` in MySQL Workbench and execute the queries against your `walmart_db` schema.

## Future Improvements
- Connect the MySQL database to **Power BI** or **Tableau** to build an interactive executive dashboard tracking branch margins and peak-shift staffing needs.
