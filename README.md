# Supply Chain & Inventory Analytics

An end-to-end portfolio project analysing sales, inventory, stockout risk, purchase orders and supplier performance for a simulated multi-warehouse retail business.

> **Data transparency:** Every record in this repository is synthetic and generated for learning and portfolio demonstration. It does not represent a real company, customer, supplier or operational outcome.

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
- **Power BI Desktop:** interactive dashboard design (build guide and DAX included)
- **GitHub:** version control and project documentation

All development tools and project data are free. No paid APIs are required.

## Repository structure
```
data/
  raw/                  # Generated source CSV files
  processed/            # Cleaned datasets and KPI exports
sql/
  01_schema_mysql.sql
  02_business_analysis_queries.sql
python/
  run_analysis.py
powerbi/
  POWER_BI_GUIDE.md
docs/
  DATA_DICTIONARY.md
  PROJECT_METHODOLOGY.md
outputs/                # Generated analysis summaries
```

## Quick start
Python 3.10+ is recommended.

```bash
python -m venv .venv
# Windows:
.venv\Scripts\activate
# macOS/Linux:
source .venv/bin/activate
pip install -r requirements.txt
python python/run_analysis.py
```

The analysis script validates records, removes duplicate/invalid sales lines, derives net sales and estimated gross profit, and exports cleaned data plus KPI summaries.


## Interactive dashboard

A browser-based dashboard is included in [`dashboard/index.html`](dashboard/index.html). To publish it with GitHub Pages, follow [`dashboard/README.md`](dashboard/README.md). The dashboard loads the public synthetic CSV data directly from this repository.

## SQL
1. Create the database and tables using `sql/01_schema_mysql.sql`.
2. Import dimension CSVs from `data/raw/`.
3. Import cleaned sales, purchase and inventory CSVs from `data/processed/` after running the Python script.
4. Run `sql/02_business_analysis_queries.sql`.

## Power BI
Follow `powerbi/POWER_BI_GUIDE.md` for the recommended star-schema relationships, DAX measures and a four-page report:
- Executive Overview
- Inventory Health
- Supplier Scorecard
- Product & Demand

## Metrics and assumptions
- Net sales = quantity × unit price × (1 − discount rate).
- Estimated gross profit = net sales − estimated product cost. It excludes freight, tax, labour, overhead and other operating expenses.
- On-time purchase order = actual delivery date is on or before expected delivery date.
- Fill rate = received quantity ÷ ordered quantity.
- Stockout observation = a product-warehouse daily snapshot with closing stock equal to zero.
- Inventory snapshots are simulated daily observations, not audited stock ledger movements.

## Deliverables
- Reproducible synthetic source data
- Python cleaning and analysis pipeline
- MySQL schema and business questions/queries
- Power BI build guide and DAX measures
- Data dictionary and methodology notes

## Portfolio integrity
This is a self-directed practice project using synthetic data. It is not paid client work or a real company case study. No actual cost savings or operational improvements are claimed. Add quantified findings to your resume only after reviewing the generated outputs and validating your dashboard.

## Author
**Soham Yadav** — [GitHub profile](https://github.com/yadavsoham73)
