#!/usr/bin/env bash
set -euo pipefail

DB_NAME="${1:-company_db}"
BACKUP_DIR="/var/backups/postgresql"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="${BACKUP_DIR}/${DB_NAME}_${TIMESTAMP}.sql.gz"
LOG_FILE="${BACKUP_DIR}/backup.log"

sudo mkdir -p "$BACKUP_DIR"
sudo chown postgres:postgres "$BACKUP_DIR"

echo "[$(date)] Starting backup of ${DB_NAME}..." | sudo tee -a "$LOG_FILE" > /dev/null
sudo -u postgres pg_dump "$DB_NAME" | gzip | sudo tee "$BACKUP_FILE" > /dev/null
sudo chown postgres:postgres "$BACKUP_FILE"

echo "[$(date)] Cleaning up backups older than 7 days..." | sudo tee -a "$LOG_FILE" > /dev/null
sudo find "$BACKUP_DIR" -name "${DB_NAME}_*.sql.gz" -type f -mtime +7 -delete

echo "[$(date)] Backup completed: ${BACKUP_FILE}" | sudo tee -a "$LOG_FILE" > /dev/null
