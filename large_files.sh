#!/bin/bash

echo "Top 20 Largest Files"

find / -type f 2>/dev/null \
-exec du -h {} + | sort -hr | head -20
