# Data dictionary

| File | Grain | Key fields |
|---|---|---|
| products.csv | One row per product | product_id, category, unit_cost, selling_price, reorder_level, lead_time_days |
| suppliers.csv | One row per supplier | supplier_id, region, contracted_lead_time_days, supplier_rating |
| warehouses.csv | One row per warehouse | warehouse_id, city, region |
| sales_orders.csv | One row per order-product line | order_id, order_date, quantity, discount_pct, order_status |
| purchase_orders.csv | One row per purchase order | supplier_id, ordered_quantity, received_quantity, expected_delivery_date, actual_delivery_date |
| inventory_snapshots.csv | One row per product-warehouse-day | snapshot_date, opening_stock, units_received, units_sold, closing_stock |

## Definitions
- Net sales = quantity × unit price × (1 − discount percentage).
- Estimated gross profit = net sales − quantity × product unit cost. It excludes logistics, taxes, labour and overhead.
- On-time = actual delivery date is on or before expected delivery date.
- Fill rate = received quantity ÷ ordered quantity.
- Stockout = closing stock equals zero.
- All records are synthetic. See PROJECT_METHODOLOGY.md.
