# Supply Chain & Inventory Analytics

An end-to-end portfolio project analysing sales, inventory, stockout risk, purchase orders and supplier performance for a simulated multi-warehouse retail business.

> **Data transparency:** Every record in this repository is synthetic and generated for learning and portfolio demonstration. It does not represent a real company, customer, supplier or operational outcome.

[![Validate and run analytics](https://github.com/yadavsoham73/supply-chain-inventory-analytics/actions/workflows/analyze.yml/badge.svg)](https://github.com/yadavsoham73/supply-chain-inventory-analytics/actions/workflows/analyze.yml)

## Project snapshot

![Automated analysis snapshot](docs/project-snapshot.svg)

**Latest verified Python run:** 25 December 2026. GitHub Actions completed successfully, ran the Python analysis, and uploaded the generated CSV outputs as the `supply-chain-analysis-outputs` artifact. [View workflow run](https://github.com/yadavsoham73/supply-chain-inventory-analytics/actions/runs/51709932252).

| Validation metric | Result |
|---|---:|
| Raw sales rows | 651 |
| Clean sales rows | 647 |
| Removed duplicate/invalid rows | 4 |
| Delivered net sales | 437,417.69 |
| Supplier on-time rate | 61.7% |
| Stockout observations | 64 |

The dataset currency is not specified, so sales are shown as numeric values without a currency symbol. These figures describe only the synthetic dataset.

## Business problem

A retail company operates multiple warehouses and wants to understand demand, reduce stockout exposure, monitor replenishment and improve supplier reliability.

## Questions this project answers

1. Which products and categories contribute the most revenue?
2. Which warehouses have the greatest stockout exposure?
3. Which products frequently fall below their reorder point?
4. Which suppliers deliver late or short-ship orders?
5. How do sales, demand and inventory levels change over time?
6. Which actions should operations managers prioritize?

## Tools

- **Python (pandas, NumPy):** data validation, cleaning, feature engineering and analysis
- **MySQL 8:** relational schema and business analysis queries
- **Power BI Desktop:** dashboard design guide and DAX measures
- **HTML, CSS, JavaScript, Chart.js:** interactive browser dashboard
- **GitHub Actions:** automated Python execution and artifact generation
- **GitHub:** version control and documentation

All project code and data are free. No paid APIs are required.

## Repository structure

```
data/
  raw/                  # Generated source CSV files
  processed/            # Created by the Python pipeline
sql/
  01_schema_mysql.sql
  02_business_analysis_queries.sql
python/
  run_analysis.py
dashboard/
  index.html
powerbi/
  POWER_BI_GUIDE.md
docs/
  DATA_DICTIONARY.md
  PROJECT_METHODOLOGY.md
  project-snapshot.svg
```

## Interactive dashboard

Open the [interactive dashboard source](dashboard/index.html). Once GitHub Pages is enabled, the published dashboard will be available at:

**https://yadavsoham73.github.io/supply-chain-inventory-analytics/dashboard/**

To enable it, follow [dashboard/README.md](dashboard/README.md). GitHub Pages is not yet confirmed as enabled.

## Run the Python analysis

Python 3.10+ is recommended.

```bash
python -m venv .venv
# Windows:
.venv\\Scripts\\activate
# macOS/Linux:
source .venv/bin/activate
pip install -r requirements.txt
python python/run_analysis.py
```

The script removes duplicate and invalid sales lines, derives net sales and estimated gross profit, calculates supplier and inventory metrics, and exports cleaned datasets plus KPI summaries.

You can also view the [GitHub Actions workflow](https://github.com/yadavsoham73/supply-chain-inventory-analytics/actions/workflows/analyze.yml). Each push to `main` runs the analysis and stores generated outputs as an artifact.

## SQL

1. Create the database and tables using `sql/01_schema_mysql.sql`.
2. Import the dimension CSVs from `data/raw/`.
3. Run the Python pipeline to create the cleaned sales, purchase-order and inventory CSVs.
4. Import those processed CSVs into their matching tables.
5. Run `sql/02_business_analysis_queries.sql` using MySQL 8.

The 12 queries cover monthly sales, category profitability, top products, warehouse performance, supplier delivery and fill rates, reorder risk, stockouts, returns/cancellations, ABC classification, average order value and inventory coverage. They were reviewed against the schema and derived columns; execute them in a local MySQL 8 instance before claiming database execution as tested.

## Power BI

Follow `powerbi/POWER_BI_GUIDE.md` for the recommended star-schema relationships, DAX measures and a four-page report:
- Executive Overview
- Inventory Health
- Supplier Scorecard
- Product & Demand

The repository contains a Power BI build guide, not a finished `.pbix` file.

## Metrics and assumptions

- Net sales = quantity × unit price × (1 − discount rate).
- Estimated gross profit = net sales − estimated product cost. It excludes freight, tax, labour, overhead and other operating expenses.
- On-time purchase order = actual delivery date is on or before expected delivery date.
- Fill rate = received quantity ÷ ordered quantity.
- Stockout observation = a product-warehouse daily snapshot with closing stock equal to zero.
- Inventory snapshots are simulated daily observations, not audited stock ledger movements.

## Portfolio integrity

This is a self-directed practice project using synthetic data. It is not paid client work or a real company case study. No actual cost savings or operational improvements are claimed. The Python workflow has been executed successfully; the SQL queries still need execution in MySQL 8, and GitHub Pages still needs to be enabled.

## Author

**Soham Yadav** — [GitHub profile](https://github.com/yadavsoham73) • [LinkedIn](https://linkedin.com/in/soham-yadav-8bb056286/)
