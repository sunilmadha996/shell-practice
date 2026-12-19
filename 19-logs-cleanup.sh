#!/bin/bash

SOURCE_DIR=$1
DAYS=${2:-14} #default days is 14 here, or else it can take value provided in $2 as second argument

if [ -z "$SOURCE_DIR" ]; then #-z flag returns true if the string length is 0. it checks if no value passed to variable. if not passed any values below will be printed else it will skip
    echo "ERROR:: Missing parameters"
    echo "USAGE:: $0 <source-dir> [days(optional default to 14)]"
    exit 1
fi 

if [ ! -d "$SOURCE_DIR" ]; then #  -d is used to check directory exist status in shell, it will be true if dir exist. if ! means opp to it, if condition works if dir not exist.
    echo "ERROR:: Directory: $SOURCE_DIR does not exist"
    exit 1
fi

echo "Scanning $SOURCE_DIR for log files older than 14 days"
FILES=$(find $SOURCE_DIR -name "*.log" -type f -mtime +$DAYS)

#echo "$FILES" # prints the files

if [ -z "$FILES" ]; then
    echo "No log files older than 14 days found"
    exit 0
fi

while IFS= read -r FILE
do
    echo "File to be deleted: $FILE"
    rm -f $FILE
    echo "File $FILE deleted"
done <<< "$FILES"

# < -> for file
# <<< -> variable / command output as input