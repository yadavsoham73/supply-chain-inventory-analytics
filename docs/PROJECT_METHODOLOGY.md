# Project methodology and limitations

## Scenario
A fictional retail business operates three warehouses and wants to monitor sales, inventory availability and supplier performance.

## Synthetic data
All source rows were generated specifically for this learning project using a fixed random seed. Product, supplier, warehouse, order and stock records do not correspond to real entities. Dates cover a limited illustrative period.

## Deliberate data quality cases
The raw sales file includes a duplicate line, an invalid negative quantity, an invalid discount percentage and an unknown product key. The Python pipeline removes these rows and reports the raw-to-clean row count.

## Metric assumptions
- Sales KPIs use delivered transactions only.
- Gross profit is an estimate based on unit cost and excludes non-product costs.
- Supplier on-time status is calculated against the expected date in the purchase-order file.
- Daily inventory records are simulated snapshots. They are not a complete perpetual inventory ledger.
- Days-of-cover in the SQL query is a proxy based on average snapshot stock divided by average daily units sold. Treat zero-demand products carefully.

## Limitations
The dataset is small and simulated. Findings are suitable for demonstrating analytical methods, not for operational decisions. A real deployment would require validated source systems, returns accounting, lead-time variability, safety-stock policy, and verified inventory transactions.
