#!/bin/bash
# ==========================================
# Bash System Maintenance - System Update Script
# Author: Shubham Jena (Celestial)
# ==========================================

LOG_FILE="$HOME/bash-system-maintenance/logs/system_update.log"
mkdir -p "$(dirname "$LOG_FILE")"

echo "[$(date)] 🚀 Starting system update and cleanup..." | tee -a "$LOG_FILE"

# ---- CHECK OPERATING SYSTEM ----
OS_TYPE=$(uname -s)

if [[ "$OS_TYPE" == "Linux" ]]; then
    # ---- DETECT PACKAGE MANAGER ----
    if command -v apt >/dev/null 2>&1; then
        PKG_MANAGER="apt"
    elif command -v dnf >/dev/null 2>&1; then
        PKG_MANAGER="dnf"
    elif command -v yum >/dev/null 2>&1; then
        PKG_MANAGER="yum"
    else
        echo "[$(date)] ❌ No supported package manager found!" | tee -a "$LOG_FILE"
        exit 1
    fi

    echo "[$(date)] 🔄 Running system update using $PKG_MANAGER..." | tee -a "$LOG_FILE"

    # ---- UPDATE COMMANDS ----
    if [ "$PKG_MANAGER" = "apt" ]; then
        sudo apt update -y && sudo apt upgrade -y 2>>"$LOG_FILE"
        sudo apt autoremove -y && sudo apt clean -y 2>>"$LOG_FILE"
    elif [ "$PKG_MANAGER" = "dnf" ]; then
        sudo dnf update -y && sudo dnf autoremove -y && sudo dnf clean all 2>>"$LOG_FILE"
    elif [ "$PKG_MANAGER" = "yum" ]; then
        sudo yum update -y && sudo yum autoremove -y && sudo yum clean all 2>>"$LOG_FILE"
    fi

    if [ $? -eq 0 ]; then
        echo "[$(date)] ✅ System update and cleanup completed successfully!" | tee -a "$LOG_FILE"
    else
        echo "[$(date)] ❌ System update failed!" | tee -a "$LOG_FILE"
    fi

else
    # ---- WINDOWS / NON-LINUX ----
    echo "[$(date)] ⚠️ System update not applicable on this OS ($OS_TYPE)." | tee -a "$LOG_FILE"
    echo "[$(date)] 💡 Tip: Run this script on a Linux system to perform real updates." | tee -a "$LOG_FILE"
fi

echo "[$(date)] ✅ Task completed." | tee -a "$LOG_FILE"
echo "--------------------------------------------------" >> "$LOG_FILE"
