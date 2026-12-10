-- fitness-sys: clean MySQL-compatible schema for TiDB Cloud Starter
-- This migration intentionally creates structure only; it imports no records.
-- Select the database configured in DB_NAME before executing this script.

CREATE TABLE IF NOT EXISTS plan_semanal (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dia VARCHAR(12) NOT NULL UNIQUE,
    desayuno VARCHAR(255) NOT NULL DEFAULT '',
    comida VARCHAR(255) NOT NULL DEFAULT '',
    cena VARCHAR(255) NOT NULL DEFAULT '',
    snack VARCHAR(255) NOT NULL DEFAULT '',
    ejercicio VARCHAR(255) NOT NULL DEFAULT '',
    descanso_horas DECIMAL(4,2) NOT NULL DEFAULT 0,
    coste_desayuno DECIMAL(10,2) NOT NULL DEFAULT 0,
    coste_comida DECIMAL(10,2) NOT NULL DEFAULT 0,
    coste_cena DECIMAL(10,2) NOT NULL DEFAULT 0,
    coste_snack DECIMAL(10,2) NOT NULL DEFAULT 0,
    coste_diario DECIMAL(10,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Optional verification: this must return zero rows on a newly initialized database.
SELECT * FROM plan_semanal ORDER BY id;
