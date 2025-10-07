
## Overview  
This service automates the execution of a remote cron endpoint on Alpine Linux 3.2 using shell scripts and the `crond` scheduler. It is designed to:  

- Periodically call a predefined cron URL.  
- Log the results to a local file with timestamps.  
- Allow the cron job to be registered or deregistered automatically.  
- Make the URL configurable via a simple text file.  

The setup involves **four files**:  

1. `cron_manager.sh`  
2. `cron_url.txt`  
3. `syscron_register.sh`  
4. `syscron_deregister.sh`  
5. `syscron_test.sh` (optional, for automated testing)  

**Project folder:**  
/var/www/localhost/htdocs/linux_host_configuration

markdown
Copy
Edit

---

## File Descriptions  

### 1. `cron_manager.sh`  
- **Purpose:** Executes the cron endpoint and logs results.  
- **Behavior:**  
  - Reads the cron URL from `cron_url.txt`.  
  - Calls the URL with `curl`.  
  - Appends the response with a timestamp to `cron_log.txt`.  
  - Logs an error if `cron_url.txt` is missing.  

- **Log file location:**  
/var/www/localhost/htdocs/linux_host_configuration/cron_log.txt

markdown
Copy
Edit

- **Example log entry:**  
[2025-08-17 11:45:00] {"status":"200","check_sum":2}

yaml
Copy
Edit

---

### 2. `cron_url.txt`  
- **Purpose:** Stores the cron URL.  
- **Content format:** Single line containing the URL to be called.  

- **Example content:**  
https://dev.hotspotnavigator.com/admin/cron

markdown
Copy
Edit

- **Why separate?**  
  - Makes the script reusable for different endpoints.  
  - URL changes can be made without editing the script itself.  

---

### 3. `syscron_register.sh`  
- **Purpose:** Registers the `cron_manager.sh` script with the system crontab on Alpine Linux.  
- **Behavior:**  
  - Ensures `cron_manager.sh` is executable.  
  - Adds a cron job entry if it doesn’t already exist.  
  - Default schedule: **every 5 minutes**.  
  - Starts `crond` daemon if not running.  

- **Example cron job created:**  
*/5 * * * * /var/www/localhost/htdocs/linux_host_configuration/cron_manager.sh

yaml
Copy
Edit

---

### 4. `syscron_deregister.sh`  
- **Purpose:** Removes the cron job associated with `cron_manager.sh` from the system crontab.  
- **Behavior:**  
  - Reads the current crontab for root.  
  - Removes any line containing the path to `cron_manager.sh`.  

- **Example execution:**  
```sh
./syscron_deregister.sh
Example output:

java
Copy
Edit
Cron job removed (if it existed).
5. syscron_test.sh (optional)
Purpose: Automatically tests the cron manager setup on Alpine.

Behavior:

Checks cron_url.txt existence.

Runs cron_manager.sh manually.

Displays last 5 log entries.

Registers the cron job.

Shows current crontab entries.

Displays the last log entry.

Example execution:

sh
Copy
Edit
./syscron_test.sh
Setup Instructions
Install dependencies on Alpine 3.2:

sh
Copy
Edit
apk update
apk add curl bash busybox-suid dcron openrc
Ensure scripts are executable:

sh
Copy
Edit
chmod +x /var/www/localhost/htdocs/linux_host_configuration/*.sh
Verify cron_url.txt exists:

sh
Copy
Edit
cat /var/www/localhost/htdocs/linux_host_configuration/cron_url.txt
Test manually (optional):

sh
Copy
Edit
cd /var/www/localhost/htdocs/linux_host_configuration
./cron_manager.sh
tail -f cron_log.txt
Register the system cron job:

sh
Copy
Edit
./syscron_register.sh
Check registered cron jobs:

sh
Copy
Edit
cat /var/spool/cron/crontabs/root
Deregister the cron job (if needed):

sh
Copy
Edit
./syscron_deregister.sh
Run automated test (optional):

sh
Copy
Edit
./syscron_test.sh
Notes
Cron daemon (crond) must be running for scheduled execution.

To change the execution frequency, edit the cron schedule inside syscron_register.sh.

To update the URL, modify only cron_url.txt.

Logs are appended, not overwritten — monitor log size in production.

Use tail -f cron_log.txt to monitor logs in real time.
