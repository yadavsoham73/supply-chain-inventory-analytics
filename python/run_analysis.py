from pathlib import Path
import pandas as pd
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
RAW, PROCESSED, OUT = ROOT/"data/raw", ROOT/"data/processed", ROOT/"outputs"
PROCESSED.mkdir(parents=True, exist_ok=True); OUT.mkdir(parents=True, exist_ok=True)

def load(name): return pd.read_csv(RAW/name)
products, suppliers, warehouses = load("products.csv"), load("suppliers.csv"), load("warehouses.csv")
sales, po, inv = load("sales_orders.csv"), load("purchase_orders.csv"), load("inventory_snapshots.csv")

sales["order_date"] = pd.to_datetime(sales["order_date"], errors="coerce")
for c in ["quantity","unit_price","discount_pct"]: sales[c] = pd.to_numeric(sales[c], errors="coerce")
before = len(sales)
sales = sales.drop_duplicates()
sales = sales[(sales.quantity > 0) & sales.discount_pct.between(0,1) & sales.product_id.isin(products.product_id)].copy()
sales["gross_sales"] = sales.quantity * sales.unit_price
sales["net_sales"] = sales.gross_sales * (1-sales.discount_pct)
cost_map = products.set_index("product_id").unit_cost
sales["estimated_gross_profit"] = sales.net_sales - sales.quantity*sales.product_id.map(cost_map)
sales["order_month"] = sales.order_date.dt.to_period("M").astype(str)

for c in ["order_date","expected_delivery_date","actual_delivery_date"]: po[c] = pd.to_datetime(po[c], errors="coerce")
po["delivery_delay_days"] = (po.actual_delivery_date-po.expected_delivery_date).dt.days
po["on_time_flag"] = (po.delivery_delay_days <= 0).astype(int)
po["fill_rate"] = np.where(po.ordered_quantity > 0, po.received_quantity/po.ordered_quantity, np.nan)
inv["snapshot_date"] = pd.to_datetime(inv.snapshot_date, errors="coerce")
inv["stockout_flag"] = (inv.closing_stock == 0).astype(int)

sales.to_csv(PROCESSED/"sales_orders_clean.csv",index=False)
po.to_csv(PROCESSED/"purchase_orders_clean.csv",index=False)
inv.to_csv(PROCESSED/"inventory_snapshots_clean.csv",index=False)

delivered = sales[sales.order_status=="Delivered"]
kpis = pd.DataFrame([
 ["Raw sales rows",before],["Clean sales rows",len(sales)],["Removed sales rows",before-len(sales)],
 ["Delivered net sales",delivered.net_sales.sum()],["Delivered units",delivered.quantity.sum()],
 ["Estimated gross profit",delivered.estimated_gross_profit.sum()],
 ["Average order value",delivered.groupby("order_id").net_sales.sum().mean()],
 ["Supplier on-time rate (%)",po.on_time_flag.mean()*100],
 ["Supplier fill rate (%)",po.fill_rate.mean()*100],
 ["Stockout observations",inv.stockout_flag.sum()]
],columns=["metric","value"])
kpis.to_csv(OUT/"kpi_summary.csv",index=False)
delivered.groupby("order_month",as_index=False).agg(net_sales=("net_sales","sum"),units_sold=("quantity","sum")).to_csv(OUT/"monthly_sales.csv",index=False)
delivered.merge(products[["product_id","category"]],on="product_id").groupby("category",as_index=False).agg(net_sales=("net_sales","sum"),units=("quantity","sum"),estimated_profit=("estimated_gross_profit","sum")).to_csv(OUT/"category_performance.csv",index=False)
po.merge(suppliers,on="supplier_id").groupby(["supplier_id","supplier_name"],as_index=False).agg(po_count=("po_id","count"),on_time_rate=("on_time_flag","mean"),avg_delay_days=("delivery_delay_days","mean"),fill_rate=("fill_rate","mean")).to_csv(OUT/"supplier_scorecard.csv",index=False)
risk=inv.groupby(["warehouse_id","product_id"],as_index=False).agg(avg_closing_stock=("closing_stock","mean"),stockout_days=("stockout_flag","sum"),units_sold=("units_sold","sum")).merge(products[["product_id","product_name","category","reorder_level"]],on="product_id")
risk["below_reorder_threshold"] = risk.avg_closing_stock < risk.reorder_level
risk.to_csv(OUT/"inventory_risk.csv",index=False)
print(f"Rows: {before:,} raw sales -> {len(sales):,} clean sales; delivered net sales: {delivered.net_sales.sum():,.2f}; supplier on-time: {po.on_time_flag.mean()*100:.1f}%; stockout observations: {inv.stockout_flag.sum():,}")
