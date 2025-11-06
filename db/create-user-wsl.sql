-- Run this inside WSL MySQL to create a user that can connect from Windows
-- Replace 'yourpassword' with a strong password of your choice

CREATE USER IF NOT EXISTS 'routeuser'@'%' IDENTIFIED BY 'yourpassword';
GRANT ALL PRIVILEGES ON routequest.* TO 'routeuser'@'%';
FLUSH PRIVILEGES;

-- Optional: restrict to specific Windows host IP instead of '%'
-- CREATE USER 'routeuser'@'192.168.1.5' IDENTIFIED BY 'yourpassword';
-- GRANT ALL PRIVILEGES ON routequest.* TO 'routeuser'@'192.168.1.5';
