

#!/bin/bash
#
# system_info.sh - Gather and save system information 
# Author: Rushita
# Date: 11/5/2025 
#
# Description:
#
# This script gathers key system information and saves it to a file for review.
#


# Output file
OUTPUT_FILE="/tmp/system_info_$(Rushita)_$(date +%Y%m%d_%H%M%S).txt"


echo "Gathering system information... Plase wait."


{
echo "============================="
echo " system Information Report"
echo " Generated on: $(date)"
echo "============================="
echo " "

# 1. System Hostname
echo "Hostname: $(hostname)"
echo ""

# 2. Operating System
echo "Operationg system:"
lsb_release -a 2>/dev/null || cat /etc/os-release
echo " "

# 3. System Uptime
echo "System Uptime:"
uptime -P
echo " "

# 4. Linux Kernel Version:"
uname -r
echo " "

# 5. CPU Information
echo "CPU Information:"
lscpu | grep -E 'Model name|CPU\(s\)|Architecture'
echo " " 

# 6. Memory Usage (Human Readable)
echo "Memory Usage:"
free -h
echo " "

# 7. Network Information (IP, MAC, etc.)
echo "Network Interfaces:"
ip -br addr show
echo " "

# 8. Filesystem Utilization (Human Readable)
echo "Filesystem Usage:" 
df -hT
echo " "

# 9. Last five lines of system log containing 'error' (case-insensitive)
echo "Recent System Errors (last 5 lines):"
sudo grep -i "error" /var/log/syslog | tail -5 2>/dev/null || echo "No recent errors found."
echo " "

echo "======================="
echo " Report Complete"
echo "======================="

} > "$OUTPUT_FILE"

echo "System information saved to: $OUTPUT_FILE" 

