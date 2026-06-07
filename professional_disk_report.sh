#!/bin/bash

DATE=$(date +"%F_%H-%M-%S")

REPORT="disk_report_$DATE.log"

{
echo "===================================="
echo " DISK USAGE REPORT "
echo "===================================="

echo
echo "Date:"
date

echo
echo "Filesystem Usage:"
df -h

echo
echo "Memory Usage:"
free -h

echo
echo "Top Directories:"
du -sh /* 2>/dev/null | sort -hr | head -10

echo
echo "Top Files:"
find / -type f 2>/dev/null \
-exec du -h {} + | sort -hr | head -10

} > $REPORT

echo "Report saved to $REPORT"
