-- PPD Admin: Run this in Supabase SQL Editor (project: khgxuruuedphulsimrzn)

CREATE TABLE IF NOT EXISTS ppd_products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  dose VARCHAR(20),
  category VARCHAR(60),
  sale_price DECIMAL(10,2) NOT NULL,
  cost_price DECIMAL(10,2) DEFAULT 0,
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS ppd_transactions (
  id SERIAL PRIMARY KEY,
  product_id INTEGER REFERENCES ppd_products(id) ON DELETE CASCADE,
  type VARCHAR(20) NOT NULL,
  quantity INTEGER NOT NULL,
  unit_price DECIMAL(10,2) DEFAULT 0,
  notes TEXT,
  transaction_date DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE ppd_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE ppd_transactions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Allow all ppd_products" ON ppd_products FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all ppd_transactions" ON ppd_transactions FOR ALL USING (true) WITH CHECK (true);

INSERT INTO ppd_products (name, dose, category, sale_price) VALUES
  ('Semaglutide', '20MG', 'Metabolic Optimization', 150),
  ('Tirzepatide', '50MG', 'Metabolic Optimization', 150),
  ('Retatrutide', '30MG', 'Metabolic Optimization', 150),
  ('Retatrutide', '20MG', 'Metabolic Optimization', 100),
  ('CJC/Ipamorelin (no DAC)', '10MG', 'Muscle Growth & Performance', 45),
  ('Tesamorelin', '10MG', 'Muscle Growth & Performance', 45),
  ('IGF-1 LR3', '1MG', 'Muscle Growth & Performance', 45),
  ('BPC-157 / TB-500', '20MG', 'Recovery & Regeneration', 45),
  ('BPC-157 / TB-500', '10MG', 'Recovery & Regeneration', 25),
  ('BPC-157', '10MG', 'Recovery & Regeneration', 25),
  ('PT-141', '10MG', 'Intimacy & Performance', 20),
  ('NAD+', '500MG', 'Cellular Vitality', 50),
  ('GHK-CU', '100MG', 'Aesthetic & Skin', 50),
  ('MT-2', '10MG', 'Aesthetic & Skin', 45),
  ('Bacteriostatic Water', '10ML', 'Essentials', 10)
ON CONFLICT DO NOTHING;
