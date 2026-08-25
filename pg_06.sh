
#!/bin/bash

report="sys_report.txt"

echo "System information report:" >> "$report"

echo "Current date and time: $(date)" >>"$report"
echo "Logged-in user $(whoami)" >> "$report"
echo "Hostname: $(hostname)" >> "$report"
echo "Current working directory $(pwd)" >> "$report"
echo  "Disk available" >> "$report"
df -h >> "$report"
echo "Available memeory" >> "$report"
free -h >> "$report"
echo "System uptime: $(uptime -p)" >> "$report"
echo "Saved as: $report"