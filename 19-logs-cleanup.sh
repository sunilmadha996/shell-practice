#!/bin/bash

SOURCE_DIR=$1
DAYS={2:-14} #default days is 14 here, or else it can take value provided in $2 as second argument

if [ -z "$SOURCE_DIR" ]; then #-z flag returns true if the string length is 0. it checks if no value passed to variable.
    echo "ERROR:: Missing parameters"
    echo "USAGE:: $0 <source-dir> [days(optional default to 14)]"
    exit 1
fi 

