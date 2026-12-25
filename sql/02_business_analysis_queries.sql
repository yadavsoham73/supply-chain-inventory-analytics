USE supply_chain_analytics;

-- 1. Monthly revenue trend
SELECT order_month, ROUND(SUM(net_sales),2) net_sales, SUM(quantity) units
FROM sales_orders WHERE order_status='Delivered' GROUP BY order_month ORDER BY order_month;

-- 2. Category profitability
SELECT p.category, ROUND(SUM(s.net_sales),2) revenue,
 ROUND(SUM(s.estimated_gross_profit),2) estimated_profit,
 ROUND(100*SUM(s.estimated_gross_profit)/NULLIF(SUM(s.net_sales),0),2) margin_pct
FROM sales_orders s JOIN products p USING(product_id)
WHERE s.order_status='Delivered' GROUP BY p.category ORDER BY revenue DESC;

-- 3. Top 10 products
SELECT p.product_name, SUM(s.quantity) units, ROUND(SUM(s.net_sales),2) revenue
FROM sales_orders s JOIN products p USING(product_id)
WHERE s.order_status='Delivered' GROUP BY p.product_id,p.product_name ORDER BY revenue DESC LIMIT 10;

-- 4. Warehouse revenue
SELECT w.warehouse_name, ROUND(SUM(s.net_sales),2) revenue, SUM(s.quantity) units
FROM sales_orders s JOIN warehouses w USING(warehouse_id)
WHERE s.order_status='Delivered' GROUP BY w.warehouse_name ORDER BY revenue DESC;

-- 5. Supplier on-time delivery
SELECT su.supplier_name, COUNT(*) purchase_orders,
 ROUND(100*AVG(p.on_time_flag),2) on_time_pct, ROUND(AVG(p.delivery_delay_days),2) avg_delay_days
FROM purchase_orders p JOIN suppliers su USING(supplier_id)
GROUP BY su.supplier_name ORDER BY on_time_pct;

-- 6. Supplier fill rate
SELECT su.supplier_name, ROUND(100*SUM(p.received_quantity)/NULLIF(SUM(p.ordered_quantity),0),2) fill_rate_pct
FROM purchase_orders p JOIN suppliers su USING(supplier_id)
GROUP BY su.supplier_name ORDER BY fill_rate_pct DESC;

-- 7. Products below reorder threshold
SELECT i.warehouse_id,p.product_id,p.product_name,AVG(i.closing_stock) avg_stock,
 p.reorder_level,SUM(i.closing_stock < p.reorder_level) days_below_reorder
FROM inventory_snapshots i JOIN products p USING(product_id)
GROUP BY i.warehouse_id,p.product_id,p.product_name,p.reorder_level
HAVING days_below_reorder > 5 ORDER BY days_below_reorder DESC;

-- 8. Stockout rate by warehouse
SELECT warehouse_id,SUM(stockout_flag) stockout_days,COUNT(*) product_days,
 ROUND(100*AVG(stockout_flag),2) stockout_rate_pct
FROM inventory_snapshots GROUP BY warehouse_id ORDER BY stockout_rate_pct DESC;

-- 9. Return/cancellation rate by month
SELECT DATE_FORMAT(order_date,'%Y-%m') month,COUNT(*) lines,
 SUM(order_status='Returned') returns,SUM(order_status='Cancelled') cancellations,
 ROUND(100*AVG(order_status IN ('Returned','Cancelled')),2) exception_pct
FROM sales_orders GROUP BY DATE_FORMAT(order_date,'%Y-%m') ORDER BY month;

-- 10. ABC revenue classification
WITH revenue AS (
 SELECT product_id,SUM(net_sales) revenue FROM sales_orders WHERE order_status='Delivered' GROUP BY product_id
), ranked AS (
 SELECT product_id,revenue,SUM(revenue) OVER(ORDER BY revenue DESC)/SUM(revenue) OVER() cumulative_share FROM revenue
)
SELECT product_id,ROUND(revenue,2) revenue,ROUND(cumulative_share*100,2) cumulative_pct,
 CASE WHEN cumulative_share<=.8 THEN 'A' WHEN cumulative_share<=.95 THEN 'B' ELSE 'C' END abc_class
FROM ranked ORDER BY revenue DESC;

-- 11. Average order value by channel
SELECT sales_channel,ROUND(SUM(net_sales)/COUNT(DISTINCT order_id),2) avg_order_value
FROM sales_orders WHERE order_status='Delivered' GROUP BY sales_channel;

-- 12. Inventory coverage proxy by product and warehouse
SELECT warehouse_id,product_id,AVG(closing_stock) avg_stock,AVG(units_sold) avg_daily_units,
 ROUND(AVG(closing_stock)/NULLIF(AVG(units_sold),0),1) days_of_cover_proxy
FROM inventory_snapshots GROUP BY warehouse_id,product_id;
