-- init-db.sql
-- Runs automatically on first PostgreSQL startup (via docker-entrypoint-initdb.d).
-- Creates one schema per microservice inside the shared "sagbox" database.
--
-- Why schemas instead of separate databases?
-- - Simpler to manage on a single PostgreSQL instance (especially on free-tier VMs)
-- - Each service still has full isolation (can't accidentally query another service's tables)
-- - Flyway migrations in each service target their own schema

CREATE SCHEMA IF NOT EXISTS sagbox_auth;
CREATE SCHEMA IF NOT EXISTS sagbox_payment;
CREATE SCHEMA IF NOT EXISTS sagbox_chat;
CREATE SCHEMA IF NOT EXISTS sagbox_jobs;
CREATE SCHEMA IF NOT EXISTS sagbox_urls;
CREATE SCHEMA IF NOT EXISTS sagbox_files;
CREATE SCHEMA IF NOT EXISTS sagbox_api;

-- Grant full access to the sagbox user on all schemas.
-- In production, you'd create separate DB users per service for tighter isolation.
GRANT ALL ON SCHEMA sagbox_auth TO sagbox;
GRANT ALL ON SCHEMA sagbox_payment TO sagbox;
GRANT ALL ON SCHEMA sagbox_chat TO sagbox;
GRANT ALL ON SCHEMA sagbox_jobs TO sagbox;
GRANT ALL ON SCHEMA sagbox_urls TO sagbox;
GRANT ALL ON SCHEMA sagbox_files TO sagbox;
GRANT ALL ON SCHEMA sagbox_api TO sagbox;
