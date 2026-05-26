#!/bin/bash

# ========================================================
# Linux System Health Monitoring Script
# =========================================================
# Author  : Rohith
# Purpose : Monitor Linux system health and store logs
# Features:
#   - RAM monitoring
#   - Disk monitoring
#   - Uptime tracking
#   - CPU intensive processes
#   - Memory intensive processes
#   - Warning alerts
# =========================================================


# =========================================================
# LOG FILE LOCATION
# =========================================================

LOG_FILE="$(dirname "$0")/../logs/system_health.log"


# =========================================================
# THRESHOLD VALUES
# =========================================================
# If RAM or Disk usage goes above these values,
# warning messages will be generated.

RAM_THRESHOLD=80
DISK_THRESHOLD=80


# =========================================================
# CURRENT DATE AND TIME
# =========================================================

CURRENT_TIME=$(date)


# =========================================================
# SYSTEM HOSTNAME
# =========================================================
# Hostname means system/server name.

HOSTNAME=$(hostname)


# =========================================================
# CALCULATE RAM USAGE PERCENTAGE
# =========================================================
# free command gives memory details
# awk extracts used and total RAM
# Formula:
#    Used RAM / Total RAM * 100

RAM_USED=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')


# =========================================================
# CALCULATE DISK USAGE PERCENTAGE
# =========================================================
# df /  -> shows root partition usage
# awk extracts usage percentage
# gsub removes % symbol

DISK_USED=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')


# =========================================================
# WRITE REPORT TO LOG FILE
# =========================================================

echo "==================================================" >> "$LOG_FILE"
echo "           SYSTEM HEALTH REPORT                   " >> "$LOG_FILE"
echo "==================================================" >> "$LOG_FILE"

echo "Time      : $CURRENT_TIME" >> "$LOG_FILE"
echo "Hostname  : $HOSTNAME" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# MEMORY INFORMATION
# =========================================================

echo "---------------- MEMORY STATUS -------------------" >> "$LOG_FILE"

echo "RAM Usage Percentage : ${RAM_USED}%" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"

free -h >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# DISK INFORMATION
# =========================================================

echo "---------------- DISK STATUS ---------------------" >> "$LOG_FILE"

echo "Disk Usage Percentage : ${DISK_USED}%" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"

df -h >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# RAM ALERT CHECK
# =========================================================

if [ "$RAM_USED" -gt "$RAM_THRESHOLD" ]; then

    echo "WARNING : RAM usage exceeded ${RAM_THRESHOLD}%" >> "$LOG_FILE"

fi


# =========================================================
# DISK ALERT CHECK
# =========================================================

if [ "$DISK_USED" -gt "$DISK_THRESHOLD" ]; then

    echo "WARNING : Disk usage exceeded ${DISK_THRESHOLD}%" >> "$LOG_FILE"

fi

echo "" >> "$LOG_FILE"


# =========================================================
# SYSTEM UPTIME
# =========================================================

echo "---------------- SYSTEM UPTIME -------------------" >> "$LOG_FILE"

uptime >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# TOP CPU CONSUMING PROCESSES
# =========================================================

echo "------------- TOP CPU PROCESSES ------------------" >> "$LOG_FILE"

ps aux --sort=-%cpu | head -6 >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# TOP MEMORY CONSUMING PROCESSES
# =========================================================

echo "----------- TOP MEMORY PROCESSES -----------------" >> "$LOG_FILE"

ps aux --sort=-%mem | head -6 >> "$LOG_FILE"

echo "" >> "$LOG_FILE"


# =========================================================
# REPORT END
# =========================================================

echo "==================================================" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
