# Food Waste Intelligence System

A beginner-to-intermediate data analytics portfolio project using **Python, Pandas, Matplotlib, and MySQL**. It explores where food waste occurs, what it costs, why it happens, and how it is handled.

## Project structure

```text
Food-Waste-Intelligence/
├── dataset/
│   └── food_waste.csv
├── sql/
│   └── analysis.sql
├── notebooks/
│   └── food_waste_analysis.ipynb
├── visualizations/
│   ├── monthly_waste_trend.png
│   ├── waste_by_category.png
│   └── waste_by_reason.png
│   ├── category_summary.csv
│   ├── city_summary.csv
│   ├── monthly_summary.csv
│   └── reason_summary.csv
└── README.md

```

## Dataset

- 1,200 rows of **synthetic sample data** for demonstration and learning.
- Date range: 2025-01-01 to 2025-12-31.
- Cities: Pune, Mumbai, Nashik, Nagpur, Dhule.
- Fields: record ID, date, city, source type, food category, quantity (kg), unit cost (INR), waste value (INR), reason, and disposition.
- `waste_value_inr` is calculated as quantity × unit cost.

**Important:** This is simulated data, not actual reporting from restaurants, stores, or households. Do not present its findings as real-world facts.

## Key Findings

- Total records analyzed: 1,200.
- Total food waste: 14,016.67 kg.
- Total estimated waste value: ₹12,36,403.01.
- Prepared Meals had the highest waste quantity among food categories.
- Waste patterns were analyzed by city, month, food category, and reason.
  
## Requirements

- Python 3.9+
- Jupyter Notebook
- pandas
- numpy
- matplotlib
- MySQL 8+ (for SQL analysis)

Install Python packages:

```bash
pip install pandas numpy matplotlib jupyter
```

## Run the Python analysis

1. Extract the project folder.
2. Open a terminal in the project root.
3. Start Jupyter:

```bash
jupyter notebook
```

4. Open `notebooks/food_waste_analysis.ipynb`.
5. Run **Kernel → Restart & Run All**.

The notebook reads `../dataset/food_waste.csv` using a relative path, so keep the folder structure unchanged.

## Run the SQL analysis (MySQL Workbench)

1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `sql/analysis.sql` and execute it. It creates the `food_waste_db` database and `food_waste` table.
3. Import `dataset/food_waste.csv` into the `food_waste` table using **Table Data Import Wizard**. Map each CSV column to its matching table column.
4. Run the analysis queries in the script. If you execute the whole script again after importing, note that its `DROP TABLE` / `CREATE TABLE` section resets the table; skip that setup section on subsequent runs.

Alternative CSV import: enable `LOCAL INFILE` in MySQL and edit the commented `LOAD DATA LOCAL INFILE` path in the SQL file to your CSV's absolute path.

## Key questions explored

1. Which food categories contribute the most waste by weight and value?
2. Which city and source type have the highest waste?
3. How does waste change month by month?
4. What are the most common / highest-volume waste reasons?
5. How is wasted food currently disposed of or recovered?

## Portfolio talking points

- Cleaned and explored a 1,200-row tabular dataset using Pandas.
- Built category, city, monthly, source, reason, and disposition summaries.
- Wrote MySQL queries using aggregation, `GROUP BY`, `CASE`, date functions, sorting, and subqueries.
- Produced visualizations to communicate waste patterns and financial impact.

## Suggested next upgrades

- Add a Streamlit dashboard with city/category/date filters.
- Build a forecasting model for monthly waste volume.
- Add a donation eligibility and recovery-priority score.
- Replace synthetic records with a properly licensed real dataset.

## License

For learning and portfolio demonstration. Dataset is synthetic and generated for this project.
