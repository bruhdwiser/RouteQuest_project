-- Insert default transport modes
INSERT INTO transport_modes (name, description, average_speed_kmh, carbon_factor) VALUES
('Car', 'Standard petrol/diesel car', 60.0, 0.2),
('Electric Car', 'Electric vehicle', 60.0, 0.05),
('Bus', 'Public bus transportation', 40.0, 0.08),
('Train', 'Railway transportation', 80.0, 0.04),
('Bicycle', 'Cycling', 15.0, 0.0),
('Walking', 'On foot', 5.0, 0.0)
ON DUPLICATE KEY UPDATE
    description = VALUES(description),
    average_speed_kmh = VALUES(average_speed_kmh),
    carbon_factor = VALUES(carbon_factor);
