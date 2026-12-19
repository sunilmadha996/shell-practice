#!/bin/bash

DISK_USAGE=$( df -hT | grep -v Filesystem )

while IFS= read -r File
do
    echo "$File"
done <<< $DISK_USAGE