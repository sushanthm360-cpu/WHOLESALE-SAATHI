PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS users (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, phone TEXT,
 password_hash TEXT NOT NULL, role TEXT NOT NULL CHECK(role IN ('admin','customer','agent')),
 active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS categories (
 id TEXT PRIMARY KEY, name TEXT NOT NULL UNIQUE, active INTEGER NOT NULL DEFAULT 1
);
CREATE TABLE IF NOT EXISTS products (
 id TEXT PRIMARY KEY, category_id TEXT REFERENCES categories(id), name TEXT NOT NULL,
 description TEXT DEFAULT '', sku TEXT UNIQUE, image_url TEXT DEFAULT '',
 price_paise INTEGER NOT NULL CHECK(price_paise >= 0), stock INTEGER NOT NULL DEFAULT 0 CHECK(stock >= 0),
 active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS orders (
 id TEXT PRIMARY KEY, customer_id TEXT NOT NULL REFERENCES users(id), agent_id TEXT REFERENCES users(id),
 status TEXT NOT NULL DEFAULT 'placed', payment_method TEXT NOT NULL, payment_status TEXT NOT NULL DEFAULT 'pending',
 subtotal_paise INTEGER NOT NULL, delivery_fee_paise INTEGER NOT NULL DEFAULT 0, total_paise INTEGER NOT NULL,
 address_name TEXT NOT NULL, address_phone TEXT NOT NULL, address_line TEXT NOT NULL,
 city TEXT NOT NULL, district TEXT NOT NULL, state TEXT NOT NULL DEFAULT 'Karnataka', pincode TEXT NOT NULL,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS order_items (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL REFERENCES orders(id), product_id TEXT REFERENCES products(id),
 product_name TEXT NOT NULL, unit_price_paise INTEGER NOT NULL, quantity INTEGER NOT NULL, line_total_paise INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id,created_at);
CREATE INDEX IF NOT EXISTS idx_orders_agent ON orders(agent_id,status);
INSERT OR IGNORE INTO categories(id,name) VALUES
('c1','Grocery & Essentials'),('c2','Fashion & Clothing'),('c3','Electronics & Mobile'),
('c4','Home & Kitchen'),('c5','Beauty & Personal Care'),('c6','Toys & Baby Products'),
('c7','Stationery & Office'),('c8','Footwear'),('c9','Health & Wellness'),
('c10','Automotive'),('c11','Sports & Fitness'),('c12','Other Categories');
