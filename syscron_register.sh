#!/bin/sh
SCRIPT_PATH="/var/www/localhost/htdocs/linux_host_configuration/cron_manager.sh"
CRON_FILE="/var/spool/cron/crontabs/root"

# Make sure script is executable
chmod +x "$SCRIPT_PATH"

# Cron job: every 5 minutes
CRON_JOB="*/5 * * * * $SCRIPT_PATH"

# Add job if it does not exist
grep -Fxq "$CRON_JOB" "$CRON_FILE" 2>/dev/null
if [ $? -eq 0 ]; then
    echo "Cron job already exists."
else
    echo "$CRON_JOB" >> "$CRON_FILE"
    echo "Cron job added."
fi

# Start cron daemon if not running
pgrep crond >/dev/null || crond
