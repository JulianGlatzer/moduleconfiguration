-- Create schema
CREATE TABLE modules (
    module_id INT PRIMARY KEY,
    name VARCHAR(255),
    powersupply_id INT
);

CREATE TABLE powersupplies (
    powersupply_id INT PRIMARY KEY,
    voltage INT,
    amperage INT
);

-- Insert power supplies
INSERT INTO powersupplies (powersupply_id, voltage, amperage) VALUES
(1, 12, 5),
(2, 24, 10),
(3, 48, 20);

-- Insert 20 modules
INSERT INTO modules (module_id, name, powersupply_id) VALUES
(100, 'Engine Control Module', 1),
(101, 'Thermal Regulation Module', 2),
(102, 'Navigation Interface Module', 3),
(103, 'Hydraulic Controller', 1),
(104, 'Communications Hub', 2),
(105, 'Power Distribution Unit', 3),
(106, 'Motion Sensor Module', 1),
(107, 'GPS Tracking Module', 2),
(108, 'Battery Management System', 3),
(109, 'Diagnostics Monitor', 1),
(110, 'Safety Interlock Controller', 2),
(111, 'Cooling Fan Regulator', 3),
(112, 'Wireless Link Adapter', 1),
(113, 'Overcurrent Protection Module', 2),
(114, 'Environmental Sensor Suite', 3),
(115, 'Signal Processing Unit', 1),
(116, 'Load Balancer Module', 2),
(117, 'Auxiliary Controls Module', 3),
(118, 'Failover Switch Module', 1),
(119, 'Remote Telemetry Module', 2);
