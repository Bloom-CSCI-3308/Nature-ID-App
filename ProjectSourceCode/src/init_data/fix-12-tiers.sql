-- fix-12-tiers.sql -- set rarity_tier for the 12 plants already in your DB.
-- Triangle cactus -> common. 7 common, 5 rare total in this set.
-- Run with: docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -f /docker-entrypoint-initdb.d/fix-12-tiers.sql'
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Acanthocereus tetragonus (L.) Hummelinck';
UPDATE plants SET rarity_tier = 'rare' WHERE scientific_name = 'Aquilegia coerulea';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Dahlia pinnata Cav.';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Gaillardia aristata';
UPDATE plants SET rarity_tier = 'rare' WHERE scientific_name = 'Goeppertia louisae (Gagnep.) Borchs. & S.Suárez';
UPDATE plants SET rarity_tier = 'rare' WHERE scientific_name = 'Monarda fistulosa';
UPDATE plants SET rarity_tier = 'rare' WHERE scientific_name = 'Penstemon strictus';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Pyrus communis L.';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Rosa chinensis Jacq.';
UPDATE plants SET rarity_tier = 'rare' WHERE scientific_name = 'Rudbeckia hirta';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Vaccinium corymbosum L.';
UPDATE plants SET rarity_tier = 'common' WHERE scientific_name = 'Viola calcarata L.';
