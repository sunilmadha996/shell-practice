#!/bin/bash

COUNTRY=INDIA

echo "Country: $COUNTRY"
echo "PID of script-1: $$"

#sh 17-script-2.sh #If execute sh 16-script-1.sh we will get below it will not access variables from 16 to 17. If give source ./17-script-2.sh then only it will access. in that case the pid will be same and can access variable from 16 to 17.
# Country: INDIA
# PID of script-1: 4711
# I am in:
# PID of script-2: 4712

source ./17-script-2.sh

# sh 16-script-1.sh
# Country: INDIA
# PID of script-1: 6225
# I am in: INDIA
# PID of script-2: 6225
