#!/bin/bash
# ==========================================
# Bash System Maintenance - Main Menu Script
# Author: Shubham Jena (Celestial)
# ==========================================

BASE_DIR="$HOME/bash-system-maintenance"
LOG_FILE="$BASE_DIR/logs/maintenance.log"

# ---- CREATE LOG DIRECTORY ----
mkdir -p "$BASE_DIR/logs"

# ---- FUNCTION: SHOW MENU ----
show_menu() {
    clear
    echo "=========================================="
    echo " 🧰  Bash System Maintenance Suite"
    echo "=========================================="
    echo "1️⃣  Run Backup"
    echo "2️⃣  System Update & Cleanup"
    echo "3️⃣  Log Monitoring"
    echo "4️⃣  Exit"
    echo "------------------------------------------"
    echo -n "👉  Choose an option [1-4]: "
}

# ---- FUNCTION: RUN BACKUP ----
run_backup() {
    echo "[$(date)] 🔹 Running backup script..." | tee -a "$LOG_FILE"
    bash "$BASE_DIR/scripts/backup.sh"
    echo "Press Enter to return to menu..."
    read
}

# ---- FUNCTION: RUN SYSTEM UPDATE ----
run_update() {
    echo "[$(date)] 🔹 Running system update script..." | tee -a "$LOG_FILE"
    bash "$BASE_DIR/scripts/system_update.sh"
    echo "Press Enter to return to menu..."
    read
}

# ---- FUNCTION: RUN LOG MONITOR ----
run_monitor() {
    echo "[$(date)] 🔹 Running log monitor script..." | tee -a "$LOG_FILE"
    bash "$BASE_DIR/scripts/log_monitor.sh"
    echo "Press Enter to return to menu..."
    read
}

# ---- MAIN MENU LOOP ----
while true; do
    show_menu
    read -r choice

    case $choice in
        1) run_backup ;;
        2) run_update ;;
        3) run_monitor ;;
        4)
            echo "[$(date)] 👋 Exiting Maintenance Suite..." | tee -a "$LOG_FILE"
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "❌ Invalid choice! Please enter 1–4."
            sleep 1
            ;;
    esac
done
