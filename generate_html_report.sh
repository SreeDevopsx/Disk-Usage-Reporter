#!/bin/bash

OUTPUT="disk_report.html"

{
echo "<html>"
echo "<body>"
echo "<h1>Disk Usage Report</h1>"
echo "<pre>"
df -h
echo "</pre>"
echo "</body>"
echo "</html>"
} > $OUTPUT

echo "HTML Report Created"
