#!/bin/bash

echo "Filesystem Report"

df -h | awk '
NR==1 {print}
NR>1 {
if($5+0 > 80)
print $0
}'
