-- Create schemas for the analytics pipeline
-- raw: source data
-- stg: cleaned and typed staging layer
-- dm: analytics data mart

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS stg;
CREATE SCHEMA IF NOT EXISTS dm;
