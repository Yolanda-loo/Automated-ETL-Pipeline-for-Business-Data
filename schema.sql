-- Schema for Business KPI Database

-- Table: Products
CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name TEXT NOT NULL
);

-- Table: Regions
CREATE TABLE Regions (
    region_id INTEGER PRIMARY KEY AUTOINCREMENT,
    region_name TEXT NOT NULL
);

-- Table: Sales
CREATE TABLE Sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_date DATE NOT NULL,
    region_id INTEGER,
    product_id INTEGER,
    revenue REAL NOT NULL,
    expenses REAL NOT NULL,
    customers INTEGER NOT NULL,
    profit REAL GENERATED ALWAYS AS (revenue - expenses) STORED,
    cac REAL GENERATED ALWAYS AS (expenses / customers) STORED,
    FOREIGN KEY (region_id) REFERENCES Regions(region_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Table: Summary (aggregated KPIs)
CREATE TABLE Summary (
    summary_id INTEGER PRIMARY KEY AUTOINCREMENT,
    region_id INTEGER,
    product_id INTEGER,
    total_revenue REAL,
    total_expenses REAL,
    total_profit REAL,
    total_customers INTEGER,
    avg_cac REAL,
    FOREIGN KEY (region_id) REFERENCES Regions(region_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
