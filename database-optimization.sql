-- BAGISTO DATABASE OPTIMIZATION INDEXES
-- Run this in phpMyAdmin or MySQL CLI

USE bagisto_db;

-- Products optimization
ALTER TABLE product_flat ADD INDEX IF NOT EXISTS idx_status (status);
ALTER TABLE product_flat ADD INDEX IF NOT EXISTS idx_visible (visible_individually);
ALTER TABLE product_inventory ADD INDEX IF NOT EXISTS idx_product_qty (product_id, qty);

-- Orders optimization  
ALTER TABLE orders ADD INDEX IF NOT EXISTS idx_customer_status (customer_id, status);
ALTER TABLE orders ADD INDEX IF NOT EXISTS idx_created_at (created_at);
ALTER TABLE order_items ADD INDEX IF NOT EXISTS idx_order_product (order_id, product_id);

-- Cart optimization
ALTER TABLE cart ADD INDEX IF NOT EXISTS idx_customer_active (customer_id, is_active);
ALTER TABLE cart_items ADD INDEX IF NOT EXISTS idx_cart_product (cart_id, product_id);

-- Customer optimization
ALTER TABLE customers ADD INDEX IF NOT EXISTS idx_email (email);
ALTER TABLE customer_groups ADD INDEX IF NOT EXISTS idx_code (code);

-- Category optimization
ALTER TABLE categories ADD INDEX IF NOT EXISTS idx_parent (parent_id);
ALTER TABLE category_translations ADD INDEX IF NOT EXISTS idx_category_locale (category_id, locale);

-- Inventory optimization
ALTER TABLE product_inventories ADD INDEX IF NOT EXISTS idx_source_product (inventory_source_id, product_id);

-- Clean old data (optional - comment out if not needed)
-- DELETE FROM cart WHERE is_active = 0 AND updated_at < DATE_SUB(NOW(), INTERVAL 30 DAY);
-- TRUNCATE TABLE sessions;

-- Optimize tables
OPTIMIZE TABLE product_flat, orders, cart, customers, categories, product_inventories;

-- Show index status
SHOW INDEX FROM product_flat;
SHOW INDEX FROM orders;
