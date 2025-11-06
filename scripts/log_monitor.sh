#!/bin/bash
# ==========================================
# Bash System Maintenance - Log Monitoring Script
# Author: Shubham Jena (Celestial)
# ==========================================

ALERT_LOG="$HOME/bash-system-maintenance/logs/monitor_alerts.log"
mkdir -p "$(dirname "$ALERT_LOG")"

echo "[$(date)] 🔍 Starting log monitoring..." | tee -a "$ALERT_LOG"

# ---- DETECT OS ----
OS_TYPE=$(uname -s)

# ---- DEFINE LOG FILE TO MONITOR ----
if [[ "$OS_TYPE" == "Linux" ]]; then
    LOG_FILES=("/var/log/syslog" "/var/log/auth.log")
else
    # For Windows/Git Bash, use a dummy log file for demonstration
    SAMPLE_LOG="$HOME/bash-system-maintenance/logs/sample_system.log"
    LOG_FILES=("$SAMPLE_LOG")

    # Create sample log if it doesn't exist
    if [ ! -f "$SAMPLE_LOG" ]; then
        cat <<EOF > "$SAMPLE_LOG"
[INFO] System running smoothly
[WARNING] Disk space running low
[ERROR] Failed to connect to network
EOF
    fi
fi

# ---- SEARCH FOR ALERT KEYWORDS ----
for LOG_FILE in "${LOG_FILES[@]}"; do
    if [ -f "$LOG_FILE" ]; then
        echo "[$(date)] Checking log file: $LOG_FILE" | tee -a "$ALERT_LOG"
        grep -iE "error|failed|warning" "$LOG_FILE" >> "$ALERT_LOG"
        echo "--------------------------------------------------" >> "$ALERT_LOG"
    else
        echo "[$(date)] ⚠️ Log file not found: $LOG_FILE" | tee -a "$ALERT_LOG"
    fi
done

echo "[$(date)] ✅ Log monitoring completed." | tee -a "$ALERT_LOG"
echo "--------------------------------------------------" >> "$ALERT_LOG"
