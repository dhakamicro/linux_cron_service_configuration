#!/bin/sh
SCRIPT_PATH="/var/www/localhost/htdocs/linux_host_configuration/cron_manager.sh"
CRON_FILE="/var/spool/cron/crontabs/root"

# Remove the line with the script path
grep -v "$SCRIPT_PATH" "$CRON_FILE" > "${CRON_FILE}.tmp"
mv "${CRON_FILE}.tmp" "$CRON_FILE"

echo "Cron job removed (if it existed)."
