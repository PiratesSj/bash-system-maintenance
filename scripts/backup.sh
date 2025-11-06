#!/bin/bash
# ==========================================
# Bash System Maintenance - Backup Script (Interactive)
# Author: Shubham Jena (Celestial)
# ==========================================

# ---- CONFIGURATION ----
BACKUP_DIR="$HOME/bash-system-maintenance/backups"
LOG_FILE="$HOME/bash-system-maintenance/logs/backup.log"

# ---- ENSURE DIRECTORIES EXIST ----
mkdir -p "$BACKUP_DIR" "$(dirname "$LOG_FILE")"

# ---- ASK USER FOR FOLDER ----
echo "📁 Enter the absolute path of the folder you want to back up:"
read -r SOURCE_DIR

# ---- VALIDATE PATH ----
if [ ! -d "$SOURCE_DIR" ]; then
    echo "❌ Error: Directory '$SOURCE_DIR' does not exist!" | tee -a "$LOG_FILE"
    exit 1
fi

# ---- TIMESTAMP ----
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

echo "[$(date)] 🚀 Starting backup of $SOURCE_DIR ..." | tee -a "$LOG_FILE"

# ---- PERFORM BACKUP ----
tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>>"$LOG_FILE"

# ---- CHECK STATUS ----
if [ $? -eq 0 ]; then
    echo "[$(date)] ✅ Backup successful! Saved as: $BACKUP_FILE" | tee -a "$LOG_FILE"
else
    echo "[$(date)] ❌ Backup failed!" | tee -a "$LOG_FILE"
    exit 1
fi

# ---- DELETE OLD BACKUPS (older than 7 days) ----
find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -exec rm {} \; -exec echo "[$(date)] 🗑️ Deleted old backup: {}" >> "$LOG_FILE" \;

echo "[$(date)] ✅ Backup task completed successfully." | tee -a "$LOG_FILE"
echo "--------------------------------------------------" >> "$LOG_FILE"
