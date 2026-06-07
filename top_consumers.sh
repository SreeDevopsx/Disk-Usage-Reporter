#!/bin/bash

echo "Top 10 Largest Directories"

du -sh /* 2>/dev/null | sort -hr | head -10
