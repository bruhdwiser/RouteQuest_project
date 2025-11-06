-- Complete SQL Schema for RouteQuest Project
-- Run this in MySQL to create the entire database

-- Create database
CREATE DATABASE IF NOT EXISTS routequest;
USE routequest;

-- ===========================================
-- TABLE CREATION
-- ===========================================

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email)
);

-- Transport modes table
CREATE TABLE IF NOT EXISTS transport_modes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    average_speed_kmh DOUBLE NOT NULL,
    carbon_factor DOUBLE NOT NULL,
    INDEX idx_name (name)
);

-- Destinations table
CREATE TABLE IF NOT EXISTS destinations (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    latitude DOUBLE,
    longitude DOUBLE,
    description TEXT,
    INDEX idx_name (name)
);

-- Attractions table
CREATE TABLE IF NOT EXISTS attractions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    latitude DOUBLE NOT NULL,
    longitude DOUBLE NOT NULL,
    destination_id BIGINT NOT NULL,
    opening_time VARCHAR(50),
    closing_time VARCHAR(50),
    FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
    INDEX idx_destination (destination_id),
    INDEX idx_name (name),
    UNIQUE KEY unique_attraction (name, destination_id)
);

-- Trip routes table
CREATE TABLE IF NOT EXISTS trip_routes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    destination_id BIGINT NOT NULL,
    transport_mode_id BIGINT NOT NULL,
    route_sequence JSON NOT NULL,
    total_distance DOUBLE,
    total_time DOUBLE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
    FOREIGN KEY (transport_mode_id) REFERENCES transport_modes(id) ON DELETE CASCADE,
    INDEX idx_user (user_id),
    INDEX idx_destination_route (destination_id),
    INDEX idx_transport (transport_mode_id)
);

-- ===========================================
-- DATA INSERTION
-- ===========================================

-- Insert transport modes
INSERT INTO transport_modes (name, description, average_speed_kmh, carbon_factor) VALUES
('Car', 'Private car travel', 60.0, 0.15),
('Bus', 'Public bus service', 40.0, 0.08),
('Train', 'Railway transport', 80.0, 0.05),
('Flight', 'Air travel', 500.0, 0.25);

-- Insert destinations
INSERT INTO destinations (name, latitude, longitude, description) VALUES
('Ajanta', 20.5520, 75.7030, 'Famous for Ajanta Caves UNESCO site'),
('Alibaug', 18.6414, 72.8722, 'Coastal town near Mumbai'),
('Aurangabad', 19.8762, 75.3433, 'Gateway to Ajanta and Ellora caves'),
('Ellora', 20.0258, 75.1778, 'UNESCO World Heritage site with cave temples'),
('Konkan', 17.1667, 73.3333, 'Coastal region with beaches and forts'),
('Lonavla', 18.7528, 73.4058, 'Hill station known for Karla Caves'),
('Mahabaleshwar', 17.9239, 73.6581, 'Hill station with strawberry farms'),
('Matheran', 18.9868, 73.2699, 'Eco-sensitive hill station'),
('Mumbai', 19.0760, 72.8777, 'Financial capital of India'),
('Nashik', 20.0110, 73.7900, 'Wine capital of India'),
('Pune', 18.5204, 73.8567, 'Cultural capital of Maharashtra'),
('Shirdi', 19.7662, 74.4774, 'Pilgrimage site of Sai Baba');

-- Insert attractions for each destination
-- Ajanta attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Ajanta Caves (main complex)', 'UNESCO World Heritage site with ancient Buddhist cave paintings', 20.5520, 75.7030, (SELECT id FROM destinations WHERE name = 'Ajanta'), '09:00', '17:30'),
('Ajanta Frescoes & Murals', 'Ancient Buddhist art and paintings in cave temples', 20.5520, 75.7030, (SELECT id FROM destinations WHERE name = 'Ajanta'), '09:00', '17:30'),
('Rock-cut Architecture (Ajanta)', 'Magnificent rock-cut Buddhist monasteries and prayer halls', 20.5520, 75.7030, (SELECT id FROM destinations WHERE name = 'Ajanta'), '09:00', '17:30');

-- Alibaug attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Kolaba Fort', '17th century fort with historical significance', 18.6414, 72.8722, (SELECT id FROM destinations WHERE name = 'Alibaug'), '06:00', '18:00'),
('Alibaug Beach', 'Popular beach destination with water sports', 18.6414, 72.8722, (SELECT id FROM destinations WHERE name = 'Alibaug'), '05:00', '19:00'),
('Kihim Beach', 'Secluded beach perfect for relaxation', 18.6414, 72.8722, (SELECT id FROM destinations WHERE name = 'Alibaug'), '05:00', '19:00'),
('Varsoli Beach', 'Beautiful beach with clear waters', 18.6414, 72.8722, (SELECT id FROM destinations WHERE name = 'Alibaug'), '05:00', '19:00'),
('Mandwa Ferry / Ferry Terminal', 'Ferry service connecting to Mumbai', 18.6414, 72.8722, (SELECT id FROM destinations WHERE name = 'Alibaug'), '06:00', '22:00');

-- Aurangabad attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Bibi Ka Maqbara', 'Tomb of Aurangzeb''s wife, known as Taj of Deccan', 19.8762, 75.3433, (SELECT id FROM destinations WHERE name = 'Aurangabad'), '06:00', '18:00'),
('Daulatabad Fort', 'Massive fort with historical importance', 19.8762, 75.3433, (SELECT id FROM destinations WHERE name = 'Aurangabad'), '06:00', '18:00'),
('Panchakki', 'Water mill and religious site', 19.8762, 75.3433, (SELECT id FROM destinations WHERE name = 'Aurangabad'), '06:00', '18:00'),
('Aurangabad Caves', 'Ancient Buddhist cave temples', 19.8762, 75.3433, (SELECT id FROM destinations WHERE name = 'Aurangabad'), '06:00', '18:00'),
('Grishneshwar Temple', 'Ancient Shiva temple', 19.8762, 75.3433, (SELECT id FROM destinations WHERE name = 'Aurangabad'), '06:00', '18:00');

-- Ellora attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Kailasa Temple (Cave 16)', 'Largest monolithic rock-cut temple in the world', 20.0258, 75.1778, (SELECT id FROM destinations WHERE name = 'Ellora'), '06:00', '18:00'),
('Buddhist Caves (Ellora)', 'Series of Buddhist cave temples', 20.0258, 75.1778, (SELECT id FROM destinations WHERE name = 'Ellora'), '06:00', '18:00'),
('Hindu & Jain Cave Temples', 'Beautiful cave temples from different religions', 20.0258, 75.1778, (SELECT id FROM destinations WHERE name = 'Ellora'), '06:00', '18:00'),
('Sculptural Reliefs', 'Intricate carvings and sculptures', 20.0258, 75.1778, (SELECT id FROM destinations WHERE name = 'Ellora'), '06:00', '18:00');

-- Konkan attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Ganpatipule', 'Famous beach and temple destination', 17.1667, 73.3333, (SELECT id FROM destinations WHERE name = 'Konkan'), '05:00', '20:00'),
('Tarkarli (beaches & diving)', 'Popular scuba diving destination', 17.1667, 73.3333, (SELECT id FROM destinations WHERE name = 'Konkan'), '05:00', '20:00'),
('Ratnagiri (beaches & forts)', 'Coastal town with historical forts', 17.1667, 73.3333, (SELECT id FROM destinations WHERE name = 'Konkan'), '05:00', '20:00'),
('Harihareshwar', 'Temple town on the coast', 17.1667, 73.3333, (SELECT id FROM destinations WHERE name = 'Konkan'), '05:00', '20:00'),
('Guhagar', 'Beach destination with historical significance', 17.1667, 73.3333, (SELECT id FROM destinations WHERE name = 'Konkan'), '05:00', '20:00');

-- Lonavla attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Tiger''s Leap', 'Scenic viewpoint in Lonavla', 18.7528, 73.4058, (SELECT id FROM destinations WHERE name = 'Lonavla'), '06:00', '18:00'),
('Bhushi Dam', 'Beautiful dam and lake', 18.7528, 73.4058, (SELECT id FROM destinations WHERE name = 'Lonavla'), '06:00', '18:00'),
('Karla Caves', 'Ancient Buddhist cave temples', 18.7528, 73.4058, (SELECT id FROM destinations WHERE name = 'Lonavla'), '06:00', '18:00'),
('Lohagad Fort', 'Historical fort with trekking trails', 18.7528, 73.4058, (SELECT id FROM destinations WHERE name = 'Lonavla'), '06:00', '18:00'),
('Rajmachi Fort', 'Twin forts with historical importance', 18.7528, 73.4058, (SELECT id FROM destinations WHERE name = 'Lonavla'), '06:00', '18:00');

-- Mahabaleshwar attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Venna Lake', 'Artificial lake in Mahabaleshwar', 17.9239, 73.6581, (SELECT id FROM destinations WHERE name = 'Mahabaleshwar'), '06:00', '18:00'),
('Arthur''s Seat', 'Highest point in Mahabaleshwar', 17.9239, 73.6581, (SELECT id FROM destinations WHERE name = 'Mahabaleshwar'), '06:00', '18:00'),
('Wilson Point', 'Popular viewpoint', 17.9239, 73.6581, (SELECT id FROM destinations WHERE name = 'Mahabaleshwar'), '06:00', '18:00'),
('Mapro Garden', 'Strawberry farm and gardens', 17.9239, 73.6581, (SELECT id FROM destinations WHERE name = 'Mahabaleshwar'), '08:00', '18:00'),
('Elephant''s Head Point', 'Unique rock formation viewpoint', 17.9239, 73.6581, (SELECT id FROM destinations WHERE name = 'Mahabaleshwar'), '06:00', '18:00');

-- Matheran attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Panorama Point', 'Scenic viewpoint in Matheran', 18.9868, 73.2699, (SELECT id FROM destinations WHERE name = 'Matheran'), '06:00', '18:00'),
('Charlotte Lake', 'Beautiful lake surrounded by forest', 18.9868, 73.2699, (SELECT id FROM destinations WHERE name = 'Matheran'), '06:00', '18:00'),
('Echo Point', 'Natural echo phenomenon spot', 18.9868, 73.2699, (SELECT id FROM destinations WHERE name = 'Matheran'), '06:00', '18:00'),
('One Tree Hill', 'Popular trekking destination', 18.9868, 73.2699, (SELECT id FROM destinations WHERE name = 'Matheran'), '06:00', '18:00'),
('Toy Train Ride / Neral-Matheran Railway', 'Scenic narrow gauge train ride', 18.9868, 73.2699, (SELECT id FROM destinations WHERE name = 'Matheran'), '06:00', '18:00');

-- Mumbai attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Chhatrapati Shivaji Terminus (CST)', 'Historic railway station and UNESCO site', 18.9402, 72.8355, (SELECT id FROM destinations WHERE name = 'Mumbai'), '06:00', '22:00'),
('Gateway of India', 'Iconic arch monument', 18.9220, 72.8347, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:00', '21:00'),
('Marine Drive (Netaji Subhash Chandra Bose Rd)', 'Popular promenade along the Arabian Sea', 18.9433, 72.8230, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:00', '22:00'),
('Elephanta Caves', 'UNESCO site with ancient sculptures', 18.9636, 72.9318, (SELECT id FROM destinations WHERE name = 'Mumbai'), '09:00', '17:30'),
('Sanjay Gandhi National Park', 'National park within city limits', 19.2167, 72.8565, (SELECT id FROM destinations WHERE name = 'Mumbai'), '07:30', '18:00'),
('Hanging Gardens (Malabar Hill)', 'Beautiful gardens with city views', 18.9543, 72.8058, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:00', '19:00'),
('Juhu Beach', 'Popular beach and promenade', 19.1040, 72.8269, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:00', '20:00'),
('Siddhivinayak Temple', 'Popular Hindu temple', 19.0179, 72.8305, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:30', '21:00'),
('Haji Ali Dargah', 'Islamic shrine on the sea', 18.9822, 72.8089, (SELECT id FROM destinations WHERE name = 'Mumbai'), '05:30', '21:00'),
('Chhatrapati Shivaji Maharaj Vastu Sangrahalaya (CSMVS)', 'Premier art and history museum', 18.9250, 72.8311, (SELECT id FROM destinations WHERE name = 'Mumbai'), '10:15', '18:00'),
('Bandra-Worli Sea Link', 'Modern bridge connecting Bandra and Worli', 19.0144, 72.8170, (SELECT id FROM destinations WHERE name = 'Mumbai'), '00:00', '23:59'),
('Colaba Causeway', 'Shopping area near Gateway of India', 18.9126, 72.8143, (SELECT id FROM destinations WHERE name = 'Mumbai'), '10:00', '22:00'),
('Dharavi', 'Asia''s largest slum, known for recycling industry', 19.0320, 72.8580, (SELECT id FROM destinations WHERE name = 'Mumbai'), '06:00', '18:00');

-- Nashik attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Trimbakeshwar Temple', 'Ancient temple dedicated to Lord Shiva', 20.0110, 73.7900, (SELECT id FROM destinations WHERE name = 'Nashik'), '05:30', '21:00'),
('Sula Vineyards', 'Popular wine tourism destination', 20.0110, 73.7900, (SELECT id FROM destinations WHERE name = 'Nashik'), '10:00', '17:00'),
('Panchavati (Ramkund)', 'Sacred area associated with Ramayana', 20.0110, 73.7900, (SELECT id FROM destinations WHERE name = 'Nashik'), '05:00', '21:00'),
('Kalaram Temple', 'Ancient temple with historical significance', 20.0110, 73.7900, (SELECT id FROM destinations WHERE name = 'Nashik'), '05:30', '21:00');

-- Pune attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Shaniwar Wada', 'Historical fort and palace', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '09:00', '17:30'),
('Aga Khan Palace', 'Historical palace and memorial', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '09:00', '17:30'),
('Sinhagad Fort', 'Historical fort with trekking opportunities', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '06:00', '18:00'),
('Dagdusheth Halwai Ganpati', 'Popular temple with silver doors', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '06:00', '22:00'),
('Raja Dinkar Kelkar Museum', 'Museum showcasing Indian culture', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '10:00', '17:30'),
('Osho International Meditation Resort', 'Spiritual retreat center', 18.5204, 73.8567, (SELECT id FROM destinations WHERE name = 'Pune'), '06:00', '21:00');

-- Shirdi attractions
INSERT INTO attractions (name, description, latitude, longitude, destination_id, opening_time, closing_time) VALUES
('Sai Baba Samadhi Mandir', 'Main temple of Sai Baba', 19.7662, 74.4774, (SELECT id FROM destinations WHERE name = 'Shirdi'), '05:00', '22:00'),
('Dwarkamai', 'Sai Baba''s residence turned temple', 19.7662, 74.4774, (SELECT id FROM destinations WHERE name = 'Shirdi'), '05:00', '22:00'),
('Chavadi', 'Place where Sai Baba took samadhi', 19.7662, 74.4774, (SELECT id FROM destinations WHERE name = 'Shirdi'), '05:00', '22:00'),
('Sai Heritage Museum', 'Museum showcasing Sai Baba''s life', 19.7662, 74.4774, (SELECT id FROM destinations WHERE name = 'Shirdi'), '09:00', '18:00');

-- ===========================================
-- USEFUL QUERIES FOR DATA FETCHING
-- ===========================================

-- Get all destinations
SELECT * FROM destinations ORDER BY name;

-- Get all attractions for a specific destination
SELECT a.*, d.name as destination_name
FROM attractions a
JOIN destinations d ON a.destination_id = d.id
WHERE d.name = 'Mumbai'
ORDER BY a.name;

-- Get attractions count per destination
SELECT d.name, COUNT(a.id) as attraction_count
FROM destinations d
LEFT JOIN attractions a ON d.id = a.destination_id
GROUP BY d.id, d.name
ORDER BY attraction_count DESC;

-- Get transport modes
SELECT * FROM transport_modes ORDER BY name;

-- Search attractions by name
SELECT a.*, d.name as destination_name
FROM attractions a
JOIN destinations d ON a.destination_id = d.id
WHERE a.name LIKE '%beach%'
ORDER BY a.name;

-- Get nearby attractions (within approximate radius)
SELECT a.*, d.name as destination_name,
       (6371 * acos(cos(radians(19.0760)) * cos(radians(a.latitude)) * cos(radians(a.longitude) - radians(72.8777)) + sin(radians(19.0760)) * sin(radians(a.latitude)))) AS distance_km
FROM attractions a
JOIN destinations d ON a.destination_id = d.id
HAVING distance_km < 50
ORDER BY distance_km;

-- Get trip routes for a user
SELECT tr.*, u.username, d.name as destination_name, tm.name as transport_mode
FROM trip_routes tr
JOIN users u ON tr.user_id = u.id
JOIN destinations d ON tr.destination_id = d.id
JOIN transport_modes tm ON tr.transport_mode_id = tm.id
ORDER BY tr.created_at DESC;

-- Get attractions in optimized order (simplified TSP result)
SELECT a.name, a.latitude, a.longitude
FROM attractions a
JOIN destinations d ON a.destination_id = d.id
WHERE d.name = 'Mumbai'
ORDER BY a.latitude, a.longitude; -- This is a simple ordering; actual TSP would be more complex

-- Get carbon emission factors
SELECT name, carbon_factor, average_speed_kmh FROM transport_modes ORDER BY carbon_factor;

-- Get destination statistics
SELECT
    d.name,
    COUNT(a.id) as total_attractions,
    AVG(a.latitude) as avg_lat,
    AVG(a.longitude) as avg_lng
FROM destinations d
LEFT JOIN attractions a ON d.id = a.destination_id
GROUP BY d.id, d.name
ORDER BY total_attractions DESC;

-- Sample user registration (for testing)
INSERT INTO users (username, email, password_hash) VALUES
('testuser', 'test@example.com', '$2a$10$example.hash.here'); -- Use proper bcrypt hash in production

COMMIT;

