CREATE TABLE IF NOT EXISTS products (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, cat TEXT NOT NULL, unit TEXT NOT NULL, price INTEGER NOT NULL CHECK(price>0), old INTEGER NOT NULL DEFAULT 0, idx INTEGER NOT NULL DEFAULT 0 CHECK(idx BETWEEN 0 AND 8), keywords TEXT NOT NULL DEFAULT '', stock INTEGER NOT NULL DEFAULT 0 CHECK(stock>=0), active INTEGER NOT NULL DEFAULT 1 CHECK(active IN (0,1)));
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS orders (id TEXT PRIMARY KEY, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, name TEXT NOT NULL, phone TEXT NOT NULL, address TEXT NOT NULL, zone TEXT NOT NULL, subtotal INTEGER NOT NULL, shipping INTEGER NOT NULL, total INTEGER NOT NULL, status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','confirmed','shipped','delivered','cancelled')), payment TEXT NOT NULL DEFAULT 'cod', request_key TEXT UNIQUE NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS order_items (order_id TEXT NOT NULL REFERENCES orders(id), product_id INTEGER NOT NULL REFERENCES products(id), name TEXT NOT NULL, unit_price INTEGER NOT NULL, qty INTEGER NOT NULL CHECK(qty>0), PRIMARY KEY(order_id,product_id));
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS settings (key TEXT PRIMARY KEY, value TEXT NOT NULL);
--> statement-breakpoint
CREATE TRIGGER IF NOT EXISTS reserve_stock BEFORE INSERT ON order_items BEGIN SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM products WHERE id=NEW.product_id AND active=1 AND stock>=NEW.qty AND price=NEW.unit_price) THEN RAISE(ABORT,'insufficient inventory or price changed') END; UPDATE products SET stock=stock-NEW.qty WHERE id=NEW.product_id; END;
--> statement-breakpoint
CREATE TRIGGER IF NOT EXISTS cancel_stock AFTER UPDATE OF status ON orders WHEN NEW.status='cancelled' AND OLD.status!='cancelled' BEGIN UPDATE products SET stock=stock+COALESCE((SELECT qty FROM order_items WHERE order_id=NEW.id AND product_id=products.id),0) WHERE id IN (SELECT product_id FROM order_items WHERE order_id=NEW.id); END;
