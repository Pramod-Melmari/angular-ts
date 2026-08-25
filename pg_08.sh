#!/bin/bash

process="$1"
report="process_report.txt"

echo "====================" > "$report"
echo "PROCESS INFORMATION REPORT" >> "$report"
echo "====================" >> "$report"

if [ -z "$process" ]; then
    echo "Please provide a process name."
    exit 1
fi
~~~
echo "Process Name: $process" >> "$report"

if pgrep -x "$process" > /dev/null; then

    echo "Process is running." >> "$report"
    echo "" >> "$report"

    ps -C "$process" -o pid,%cpu,%mem,comm >> "$report"

else

    echo "Process is NOT running." >> "$report"

fi

echo "" >> "$report"
echo "Report saved as: $report"