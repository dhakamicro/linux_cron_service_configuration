#!/bin/sh
# Alpine version: automated test script for cron_manager service

BASE_DIR="/var/www/localhost/htdocs/linux_host_configuration"
MANAGER="$BASE_DIR/cron_manager.sh"
REGISTER="$BASE_DIR/syscron_register.sh"
URL_FILE="$BASE_DIR/cron_url.txt"
LOGFILE="$BASE_DIR/cron_log.txt"

echo "=== Alpine Cron Service Test Script ==="

# 1. Verify URL file
if [ -f "$URL_FILE" ]; then
    echo "[PASS] cron_url.txt exists. Content:"
    cat "$URL_FILE"
else
    echo "[FAIL] cron_url.txt does not exist!"
    exit 1
fi

# 2. Test cron_manager.sh manually
echo "=== Running cron_manager.sh manually ==="
$MANAGER
echo "[INFO] Last 5 log entries:"
tail -n 5 "$LOGFILE"

# 3. Register cron job
echo "=== Registering cron job ==="
$REGISTER

# 4. Check crontab
echo "=== Current crontab entries ==="
cat /var/spool/cron/crontabs/root 2>/dev/null || echo "[INFO] No crontab found"

# 5. Display last log entry
echo "=== Last log entry ==="
tail -n 1 "$LOGFILE"

echo "=== Test Completed ==="
