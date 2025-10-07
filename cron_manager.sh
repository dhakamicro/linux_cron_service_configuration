#!/bin/sh
# Alpine version: cron_manager.sh

BASE_DIR="/var/www/localhost/htdocs/linux_host_configuration"
URL_FILE="$BASE_DIR/cron_url.txt"
LOGFILE="$BASE_DIR/cron_log.txt"

# Check URL file
if [ ! -f "$URL_FILE" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: cron_url.txt not found!" >> "$LOGFILE"
    exit 1
fi

URL=$(cat "$URL_FILE")

# Call URL and append log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] $(curl -s "$URL")" >> "$LOGFILE"
