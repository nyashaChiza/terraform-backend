-- =====================================================================
-- Add new exercises + machines to the live catalog (Neon / Postgres).
--
-- Target:  paste into the Neon SQL editor. DOES NOT run automatically.
-- Safety:  one transaction; idempotent (each row is inserted only if an
--          exercise/equipment of that name doesn't already exist, matched
--          case-insensitively), so it's safe to re-run.
--
-- Why a script: db/seed.py only seeds when the tables are empty, so adding
-- rows to app/seed_data/*.py does NOT reach an already-seeded prod DB. This
-- inserts the same new rows directly. (It mirrors app/seed_data/exercises.py
-- and equipment.py, which were updated in the same change for fresh installs.)
--
-- Notes:
--   * exercises.primary_muscle / stress_level are native enums on prod;
--     bare string literals ('Chest','High') coerce into them fine. The
--     equipment_category column was added as VARCHAR, so its text is fine too.
--   * secondary_muscles is a `json` column -> '[...]'::json.
--   * Focus areas requested: bench press variations, more back work,
--     overhead tricep extensions, rotary torso, and more machines.
-- =====================================================================

BEGIN;

-- ---------------------------------------------------------------------
-- 1. New exercises (insert-if-absent, by name).
-- ---------------------------------------------------------------------

-- Bench press variations
INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Incline Barbell Bench Press', 'Chest', '["Shoulders","Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Incline Barbell Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Decline Barbell Bench Press', 'Chest', '["Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Decline Barbell Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Flat Dumbbell Bench Press', 'Chest', '["Shoulders","Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Flat Dumbbell Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Incline Dumbbell Bench Press', 'Chest', '["Shoulders","Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Incline Dumbbell Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Smith Machine Bench Press', 'Chest', '["Shoulders","Arms"]'::json, 'High', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Smith Machine Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Incline Chest Press (Machine)', 'Chest', '["Shoulders"]'::json, 'Medium', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Incline Chest Press (Machine)'));

-- Back
INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'T-Bar Row', 'Back', '["Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('T-Bar Row'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Pendlay Row', 'Back', '["Arms"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Pendlay Row'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Single-Arm Dumbbell Row', 'Back', '["Arms"]'::json, 'Medium', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Single-Arm Dumbbell Row'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Chest-Supported Row (Machine)', 'Back', '["Arms"]'::json, 'Medium', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Chest-Supported Row (Machine)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Assisted Pull-Up (Machine)', 'Back', '["Arms"]'::json, 'Medium', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Assisted Pull-Up (Machine)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Close-Grip Lat Pulldown', 'Back', '["Arms"]'::json, 'Medium', 'cable', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Close-Grip Lat Pulldown'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Straight-Arm Pulldown (Cable)', 'Back', '[]'::json, 'Medium', 'cable', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Straight-Arm Pulldown (Cable)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Shoulder Shrug (Dumbbell)', 'Back', '["Shoulders"]'::json, 'Low', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Shoulder Shrug (Dumbbell)'));

-- Overhead tricep extensions + more arm work
INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Overhead Tricep Extension (Dumbbell)', 'Arms', '[]'::json, 'Medium', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Overhead Tricep Extension (Dumbbell)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Overhead Tricep Extension (Cable)', 'Arms', '[]'::json, 'Medium', 'cable', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Overhead Tricep Extension (Cable)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Overhead Rope Extension (Cable)', 'Arms', '[]'::json, 'Medium', 'cable', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Overhead Rope Extension (Cable)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Skull Crushers (EZ Bar)', 'Arms', '[]'::json, 'Medium', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Skull Crushers (EZ Bar)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Close-Grip Bench Press', 'Arms', '["Chest"]'::json, 'High', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Close-Grip Bench Press'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Preacher Curl (Machine)', 'Arms', '[]'::json, 'Medium', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Preacher Curl (Machine)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Hammer Curl (Dumbbell)', 'Arms', '[]'::json, 'Low', 'free_weight', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Hammer Curl (Dumbbell)'));

-- Core
INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Rotary Torso (Machine)', 'Core', '["Back"]'::json, 'Medium', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Rotary Torso (Machine)'));

-- Leg machines
INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Hack Squat (Machine)', 'Legs', '["Core"]'::json, 'High', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Hack Squat (Machine)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Smith Machine Squat', 'Legs', '["Core"]'::json, 'High', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Smith Machine Squat'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Seated Calf Raise (Machine)', 'Legs', '[]'::json, 'Low', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Seated Calf Raise (Machine)'));

INSERT INTO exercises (name, primary_muscle, secondary_muscles, stress_level, equipment_category, created, updated)
SELECT 'Standing Calf Raise (Machine)', 'Legs', '[]'::json, 'Low', 'machine', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM exercises e WHERE lower(e.name) = lower('Standing Calf Raise (Machine)'));

-- ---------------------------------------------------------------------
-- 2. New equipment / machines (insert-if-absent, by name).
--    equipment.category is VARCHAR (native_enum=False), so text is fine.
-- ---------------------------------------------------------------------
INSERT INTO equipment (name, category, is_bodyweight, created)
SELECT v.name, v.cat, false, NOW()
FROM (VALUES
    ('Smith Machine','machine'),
    ('Hack Squat Machine','machine'),
    ('T-Bar Row Machine','machine'),
    ('Chest-Supported Row Machine','machine'),
    ('Assisted Pull-Up/Dip Machine','machine'),
    ('Calf Raise Machine','machine'),
    ('Preacher Curl Machine','machine'),
    ('Rotary Torso Machine','machine'),
    ('Incline Chest Press Machine','machine')
) AS v(name, cat)
WHERE NOT EXISTS (SELECT 1 FROM equipment e WHERE lower(e.name) = lower(v.name));

-- ---------------------------------------------------------------------
-- Sanity checks (review before COMMIT).
-- ---------------------------------------------------------------------
SELECT count(*) AS total_exercises FROM exercises;
SELECT count(*) AS total_equipment FROM equipment;
SELECT name, primary_muscle, equipment_category
FROM   exercises
WHERE  equipment_category IS NOT NULL
ORDER  BY primary_muscle, name;

COMMIT;
