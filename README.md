# Automated PostgreSQL Backups, Retention & Restore Verification

Automated backup pipeline for PostgreSQL on Ubuntu 22.04 (`jammy`) using `pg_dump`, daily `cron` scheduling, 7-day retention cleanup, and automated restore testing.

## Project Files

- `backup.sh` — Runs `pg_dump` with `gzip` compression, names archives using `YYYY-MM-DD_HH-MM-SS` timestamps, and removes files older than 7 days via `find -mtime +7`.
- `install_cron.sh` — Deploys `backup.sh` to `/usr/local/bin/pg_backup.sh` and configures a root `crontab` entry running daily at `02:00`.
- `test_restore.sh` — Restores the newest backup archive into a temporary database (`company_db_restore_test`), validates table row counts, and drops the test database.
