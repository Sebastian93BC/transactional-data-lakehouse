#!/bin/sh
set -e

psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d postgres <<SQL
CREATE ROLE ducklake LOGIN PASSWORD 'ducklake';
CREATE ROLE dagster  LOGIN PASSWORD 'dagster';
CREATE DATABASE ducklake OWNER ducklake;
CREATE DATABASE dagster  OWNER dagster;
REVOKE ALL ON DATABASE ducklake FROM PUBLIC;
REVOKE ALL ON DATABASE dagster  FROM PUBLIC;
SQL
