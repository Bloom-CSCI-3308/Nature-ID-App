CREATE TABLE IF NOT EXISTS users (
  user_id SERIAL PRIMARY KEY,        -- auto-numbering id
  username VARCHAR(50) UNIQUE NOT NULL,
  password CHAR(60) NOT NULL,        -- bcrypt hashes are 60 characters
  email VARCHAR(254),                -- optional recovery email for resetting a forgotten password
  points INT DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS password_resets (
  token_hash CHAR(64) PRIMARY KEY,   -- SHA-256 of the emailed reset token; the token itself is never stored
  user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
  expires_at TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS plants (
  plant_id SERIAL PRIMARY KEY,
  common_name VARCHAR(100) NOT NULL,
  scientific_name VARCHAR(150) UNIQUE NOT NULL,
  plant_description TEXT,
  family VARCHAR(100),
  common_type VARCHAR(100),
  iucn_status VARCHAR(50),
  iucn_rarity VARCHAR(20),
  rarity_tier VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS users_to_plants (
  user_plant_id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
  plant_id INT NOT NULL REFERENCES plants(plant_id) ON DELETE CASCADE,
  location VARCHAR(100),
  found_at TIMESTAMP DEFAULT NOW(),
  image_path VARCHAR(300),
  organ VARCHAR(20)
);
CREATE TABLE IF NOT EXISTS badges (
badge_id SERIAL PRIMARY KEY,
badge_name VARCHAR(50),
badge_description VARCHAR(200),
badge_requirements INT NOT NULL
);

CREATE TABLE IF NOT EXISTS users_to_badges (
PRIMARY KEY (user_id, badge_id),
user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
badge_id INT NOT NULL REFERENCES badges(badge_id) ON DELETE CASCADE,
obtained_at TIMESTAMP DEFAULT NOW()
);

-- Catalogue columns, for databases created before this change.
-- Safe to run on an existing database (IF NOT EXISTS, no data lost).
ALTER TABLE plants ADD COLUMN IF NOT EXISTS family VARCHAR(100);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS common_type VARCHAR(100);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS iucn_status VARCHAR(50);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS iucn_rarity VARCHAR(20);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS rarity_tier VARCHAR(20);
