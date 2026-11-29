-- add-rarity-tier.sql -- run ONCE on your existing database, BEFORE restarting web.
-- Adds plants.rarity_tier, a FIXED tier per species, set before anyone finds it.
-- Safe to run twice: IF NOT EXISTS, no data lost.
-- After this, run backfill-rarity-tier.sql in the same pack to fill the
-- tier for the species already in your plants table. New installs get the
-- tier from the regenerated plants-seed.sql instead, no backfill needed.
ALTER TABLE plants ADD COLUMN IF NOT EXISTS rarity_tier VARCHAR(20);
