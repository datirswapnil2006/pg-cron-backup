#!/usr/bin/env bash
set -euo pipefail

sudo cp ./backup.sh /usr/local/bin/pg_backup.sh
sudo chmod +x /usr/local/bin/pg_backup.sh

CRON_JOB="0 2 * * * /usr/local/bin/pg_backup.sh company_db"

(sudo crontab -l 2>/dev/null | grep -v '/usr/local/bin/pg_backup.sh' || true; echo "$CRON_JOB") | sudo crontab -
echo "Installed daily 02:00 cron job:"
sudo crontab -l
