#!/bin/bash

REPORT_DIR="reports"

mkdir -p $REPORT_DIR

REPORT_FILE="$REPORT_DIR/daily_report.txt"

{
echo "Disk Report"
date
echo
df -h
echo
du -sh /home/* 2>/dev/null
} > $REPORT_FILE

echo "Saved to $REPORT_FILE"
