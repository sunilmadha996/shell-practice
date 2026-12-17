#!/bin/bash

SECONDS=0

sleep 5

print_total_time(){
    echo -e "$TIMESTAMP [INFO] Script executed in $G $SECONDS seconds $N"
}

print_total_time