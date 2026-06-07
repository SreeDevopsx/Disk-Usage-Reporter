#!/bin/bash

THRESHOLD=80

df -h | while read line
do
usage=$(echo $line | awk '{print $5}' | sed 's/%//')

if [[ "$usage" =~ ^[0-9]+$ ]]
then
    if [ $usage -ge $THRESHOLD ]
    then
        echo "WARNING: $line"
    fi
fi

done
