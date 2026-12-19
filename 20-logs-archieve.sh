#!/bin/bash

SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14}

if [ -z $SOURCE_DIR ] || [ -z $DEST_DIR ]; then
    echo " Either source directory or destination directory is empty"
    echo " Usage:: [ SOURCE_DIR ] [ DEST_DIR ] [ DAYS, default is 14]"
    exit 1
fi

if [ ! -d $SOURCE_DIR ]; then #  -d is used to check directory exist status in shell, it will be true if dir exist. if ! means opp to it, if condition works if dir not exist and print below.
    echo " source directory $SOURCE_DIR does not exist"
    exit 1
fi

if [ ! -d $DEST_DIR ]; then
    echo " destination directory $DEST_DIR does not exist"
    exit 1
fi

FILES=$(find "$SOURCE_DIR" -name "*.log" -type f -mtime +$DAYS) 

if [ -z "$FILES" ]; then
    echo " no files found older than 14 days"
    exit 0
fi

# while IFS= read -r File
# do
#     echo "$File"
# done <<< "$FILES"

TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)

ARCHIEVE_FILE= "$DEST_DIR/logs-archieve-$TIMESTAMP.tar.gz"
tar -czvf  $ARCHIEVE_FILE  $FILES
