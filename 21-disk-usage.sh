#!/bin/bash

DISK_USAGE=$( df -hT | grep -v Filesystem )

while
do
    IFS= read -r File
    echo "$File"
done <<< $DISK_USAGE