#!/bin/bash

if [ ! -f "students.csv" ]; then
    echo "Error: students.csv does not exist."
    exit 1
fi

total_lines=$(wc -l < students.csv)
echo "Total number of lines: $total_lines"

cse_count=$(grep -c ",CSE$" students.csv)
echo "Number of CSE students: $cse_count"

ee_count=$(grep -c ",EE$" students.csv)
echo "Number of EE students: $ee_count"

echo "Analysis Completed"