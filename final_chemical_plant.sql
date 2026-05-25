DROP TABLE IF EXISTS raw_materials;
CREATE TABLE raw_materials (
    material_id SERIAL PRIMARY KEY,
    material_name VARCHAR(100),
    supplier_name VARCHAR(100),
    quantity_kg FLOAT,
    cost_per_kg FLOAT
);
INSERT INTO raw_materials
(material_name, supplier_name, quantity_kg, cost_per_kg)

VALUES
('Methane','Reliance Industries',5000,45),
('Sulfuric Acid','Tata Chemicals',3000,60),
('Catalyst A','Larsen & Toubro',1000,150),
('Water','Local Supply',10000,5),
('Ethanol','Indian Oil Corporation',2500,80),
('Ammonia','GAIL',4000,55),
('Hydrochloric Acid','Larsen & Toubro',3500,70),
('Sodium Hydroxide','Reliance Industries',2800,65),
('Benzene','Bharat Petroleum',2200,120),
('Acetone','Hindustan Petroleum',1800,110),
('Phenol','Indian Oil Corporation',1600,140),
('Nitrogen Gas','Linde India',5000,25),
('Oxygen Gas','Air Liquide',4500,30),
('Hydrogen Gas','Reliance Industries',3000,90),
('Carbon Dioxide','Praxair India',4200,20),
('Catalyst B','Larsen & Toubro',900,180),
('Polymer Resin','GAIL',2700,130),
('Caustic Soda','Tata Chemicals',3100,75),
('Urea Solution','IFFCO',3800,50),
('Phosphoric Acid','Paradeep Phosphates',2600,95);
---to get most expensive
SELECT*FROM raw_materials;
SELECT material_name,cost_per_kg
FROM raw_materials ORDER BY cost_per_kg DESC;
---lowest stock material
SELECT*FROM raw_materials;
SELECT material_name,quantity_kg
FROM raw_materials ORDER BY quantity_kg DESC;
--- AVG COST  SUPPLIER WISE

SELECT supplier_name,

COUNT(*) AS total_products,

SUM(quantity_kg) AS total_quantity,

AVG(cost_per_kg) AS average_cost

FROM raw_materials

GROUP BY supplier_name;

---using reactor data

CREATE TABLE reactors__data (
    reactor_id SERIAL PRIMARY KEY,
    reactor_name VARCHAR(50),
    reactor_type VARCHAR(50),
    capacity_liters FLOAT,
    operating_pressure FLOAT
);
INSERT INTO reactors__data
(reactor_name, reactor_type, capacity_liters, operating_pressure)

VALUES
('R-101','Batch Reactor',5000,2.5),
('R-102','CSTR',7000,3.0),
('R-103','PFR',6000,2.8),
('R-104','Batch Reactor',4500,2.2),
('R-105','CSTR',8000,3.5),
('R-106','PFR',7500,3.1),
('R-107','Batch Reactor',5500,2.7),
('R-108','CSTR',7200,3.3),
('R-109','PFR',6800,2.9),
('R-110','Batch Reactor',5200,2.4);
SELECT * FROM reactors__data;
SELECT reactor_name,
capacity_liters
FROM reactors__data
ORDER BY capacity_liters DESC;

SELECT reactor_name,
operating_pressure
FROM reactors__data
ORDER BY operating_pressure DESC;



CREATE TABLE production_batches (
    batch_id SERIAL PRIMARY KEY,
    reactor_id INT,
    product_name VARCHAR(100),
    production_date DATE,
    quantity_produced FLOAT,
    yield_percentage FLOAT
);

INSERT INTO production_batches
(reactor_id, product_name, production_date,
quantity_produced, yield_percentage)

VALUES
(1,'Ethanol','2025-05-01',4500,90),
(2,'Ammonia','2025-05-02',6000,85),
(3,'Polymer','2025-05-03',5500,92),
(4,'Methanol','2025-05-04',4000,88),
(5,'Sulfuric Acid','2025-05-05',7000,91),
(6,'Hydrogen Gas','2025-05-06',6500,87),
(7,'Nitric Acid','2025-05-07',5000,89),
(8,'Ethanol','2025-05-08',7200,93),
(9,'Ammonia','2025-05-09',6100,86),
(10,'Polymer','2025-05-10',5800,90);

SELECT * FROM production_batches;

SELECT product_name,
yield_percentage
FROM production_batches
ORDER BY yield_percentage DESC;

SELECT AVG(quantity_produced)
FROM production_batches;



CREATE TABLE reactor_logs (
    log_id SERIAL PRIMARY KEY,
    reactor_id INT,
    temperature FLOAT,
    pressure FLOAT,
    log_time TIMESTAMP
);

INSERT INTO reactor_logs
(reactor_id, temperature, pressure, log_time)

VALUES
(1,95,2.1,'2025-05-22 10:00:00'),
(1,97,2.2,'2025-05-22 10:05:00'),
(1,120,3.0,'2025-05-22 10:10:00'),
(2,100,2.5,'2025-05-22 10:15:00'),
(2,115,2.7,'2025-05-22 10:20:00'),
(3,105,2.6,'2025-05-22 10:25:00'),
(4,108,2.9,'2025-05-22 10:30:00'),
(5,125,3.5,'2025-05-22 10:35:00'),
(6,98,2.4,'2025-05-22 10:40:00'),
(7,111,2.8,'2025-05-22 10:45:00');

SELECT * FROM reactor_logs;

SELECT reactor_id,
temperature,

CASE
WHEN temperature > 110 THEN 'Danger'
ELSE 'Safe'
END AS safety_status

FROM reactor_logs;

SELECT AVG(temperature)
FROM reactor_logs;

SELECT MAX(pressure)
FROM reactor_logs;



CREATE TABLE quality_testing (
    test_id SERIAL PRIMARY KEY,
    batch_id INT,
    purity_percentage FLOAT,
    ph_value FLOAT,
    test_result VARCHAR(20)
);

INSERT INTO quality_testing
(batch_id, purity_percentage, ph_value, test_result)

VALUES
(1,98,7,'Pass'),
(2,82,5,'Fail'),
(3,96,6.8,'Pass'),
(4,88,6,'Pass'),
(5,79,4.5,'Fail'),
(6,94,7.2,'Pass'),
(7,90,6.5,'Pass'),
(8,97,7,'Pass'),
(9,84,5.2,'Fail'),
(10,95,6.9,'Pass');

SELECT * FROM quality_testing;

SELECT *
FROM quality_testing
WHERE test_result = 'Fail';



