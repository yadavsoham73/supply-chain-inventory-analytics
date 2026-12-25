CREATE DATABASE IF NOT EXISTS supply_chain_analytics;
USE supply_chain_analytics;

CREATE TABLE products (
 product_id VARCHAR(10) PRIMARY KEY, product_name VARCHAR(120), category VARCHAR(50),
 unit_cost DECIMAL(10,2), selling_price DECIMAL(10,2), reorder_level INT,
 lead_time_days INT, supplier_id VARCHAR(10)
);
CREATE TABLE suppliers (
 supplier_id VARCHAR(10) PRIMARY KEY, supplier_name VARCHAR(100), region VARCHAR(30),
 contracted_lead_time_days INT, supplier_rating DECIMAL(2,1)
);
CREATE TABLE warehouses (
 warehouse_id VARCHAR(10) PRIMARY KEY, warehouse_name VARCHAR(100), city VARCHAR(50), region VARCHAR(30)
);
CREATE TABLE sales_orders (
 order_id VARCHAR(20), order_date DATE, warehouse_id VARCHAR(10), product_id VARCHAR(10),
 quantity INT, unit_price DECIMAL(10,2), discount_pct DECIMAL(5,2),
 sales_channel VARCHAR(30), order_status VARCHAR(30),
 gross_sales DECIMAL(14,2), net_sales DECIMAL(14,2), estimated_gross_profit DECIMAL(14,2),
 order_month VARCHAR(7), INDEX idx_sales_date(order_date), INDEX idx_sales_product(product_id)
);
CREATE TABLE purchase_orders (
 po_id VARCHAR(20) PRIMARY KEY, supplier_id VARCHAR(10), warehouse_id VARCHAR(10), product_id VARCHAR(10),
 order_date DATE, expected_delivery_date DATE, actual_delivery_date DATE,
 ordered_quantity INT, received_quantity INT, po_status VARCHAR(30),
 delivery_delay_days INT, on_time_flag INT, fill_rate DECIMAL(8,4)
);
CREATE TABLE inventory_snapshots (
 snapshot_date DATE, warehouse_id VARCHAR(10), product_id VARCHAR(10),
 opening_stock INT, units_received INT, units_sold INT, closing_stock INT, stockout_flag INT,
 INDEX idx_inv_date(snapshot_date), INDEX idx_inv_product(product_id), INDEX idx_inv_warehouse(warehouse_id)
);
