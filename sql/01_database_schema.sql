-- TechMart
CREATE DATABASE techmart_db;

CREATE SCHEMA IF NOT EXISTS retail;

SELECT
    current_database() AS database_name,
    schema_name
FROM information_schema.schemata
WHERE schema_name = 'retail';