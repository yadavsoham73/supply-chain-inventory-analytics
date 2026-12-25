# Power BI dashboard build guide

## Import data
Use cleaned fact tables from `data/processed/` after running the Python script, plus dimensions from `data/raw/`:
- sales_orders_clean.csv
- purchase_orders_clean.csv
- inventory_snapshots_clean.csv
- products.csv
- suppliers.csv
- warehouses.csv

## Model relationships
- Products[product_id] 1:* Sales[product_id]
- Products[product_id] 1:* Inventory[product_id]
- Suppliers[supplier_id] 1:* PurchaseOrders[supplier_id]
- Warehouses[warehouse_id] 1:* Sales[warehouse_id]
- Warehouses[warehouse_id] 1:* Inventory[warehouse_id]
- Warehouses[warehouse_id] 1:* PurchaseOrders[warehouse_id]

Use single-direction filtering from dimensions to facts. Add a calendar table and connect it to the relevant date fields; use inactive relationships or separate role-playing date tables for multiple date roles.

## DAX measures
```DAX
Net Sales = CALCULATE(SUM(Sales[net_sales]), Sales[order_status] = "Delivered")
Units Sold = CALCULATE(SUM(Sales[quantity]), Sales[order_status] = "Delivered")
Estimated Gross Profit = CALCULATE(SUM(Sales[estimated_gross_profit]), Sales[order_status] = "Delivered")
Estimated Gross Margin % = DIVIDE([Estimated Gross Profit], [Net Sales])
Sales Orders = CALCULATE(DISTINCTCOUNT(Sales[order_id]), Sales[order_status] = "Delivered")
Average Order Value = DIVIDE([Net Sales], [Sales Orders])
On-Time Delivery % = DIVIDE(SUM(PurchaseOrders[on_time_flag]), COUNTROWS(PurchaseOrders))
Supplier Fill Rate % = DIVIDE(SUM(PurchaseOrders[received_quantity]), SUM(PurchaseOrders[ordered_quantity]))
Stockout Observations = SUM(Inventory[stockout_flag])
Average Closing Stock = AVERAGE(Inventory[closing_stock])
```

## Report pages
1. **Executive Overview:** net sales, units, estimated gross profit, AOV, monthly sales trend, revenue by category and warehouse.
2. **Inventory Health:** stockout observations, average stock, products below reorder threshold, inventory trend.
3. **Supplier Scorecard:** on-time delivery, fill rate, average delay and supplier ranking.
4. **Product & Demand:** top products, ABC class, sales channels and category contribution.

## Presentation
Use a 16:9 canvas, consistent typography, restrained colours, descriptive titles and slicers for month, category and warehouse. Put the business takeaway in each page title/subtitle. Do not use invented savings claims.
