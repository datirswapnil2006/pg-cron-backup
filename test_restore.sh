#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/var/backups/postgresql"
TEST_DB="company_db_restore_test"
LATEST_BACKUP=$(sudo ls -1t "${BACKUP_DIR}"/company_db_*.sql.gz | head -n 1)

echo "Testing restore using: ${LATEST_BACKUP}"
sudo -u postgres psql -c "DROP DATABASE IF EXISTS ${TEST_DB};"
sudo -u postgres psql -c "CREATE DATABASE ${TEST_DB};"

gunzip -c "$LATEST_BACKUP" | sudo -u postgres psql -v ON_ERROR_STOP=1 -d "$TEST_DB" > /dev/null

ROW_COUNT=$(sudo -u postgres psql -t -A -d "$TEST_DB" -c "SELECT count(*) FROM employees;")
echo "Restore verified successfully. Recovered rows in employees: ${ROW_COUNT}"

sudo -u postgres psql -c "DROP DATABASE IF EXISTS ${TEST_DB};"
