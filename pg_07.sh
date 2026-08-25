#!/bin/bash

report="login_report.txt"
user="$1"

echo "" >> "$report"
echo "1. Currently Logged-in Users:" >> "$report"
who >> "$report"

echo "" >> "$report"
echo "2. Login Time of Each User:" >> "$report"
who | awk '{print "User: " $1 "  Login Time: " $3 " " $4}' >> "$report"

logged_users=$(who | wc -l)
echo "" >> "$report"
echo "3. Number of Logged-in Users: $logged_users" >> "$report"

echo "" >> "$report"
echo "4. Checking User: $user"

if [ -z "$user" ]; then
    echo "No username was provided." >> "$report"
elif who | awk '{print $1}' | grep -qx "$user"; then
    echo "User $user is currently logged in." >> "$report"
else
    echo "User $user is NOT currently logged in." >> "$report"
fi

echo "" >> "$report"
echo "5. Last 10 User Logins:" >> "$report"
last -n 10 >> "$report"

unique_users=$(last | awk 'NF >= 1 && $1 !~ /^(wtmp|reboot|shutdown)$/ {print $1}' | sort -u | wc -l)

echo "" >> "$report"
echo "6. Number of Unique Users Who Logged In: $unique_users" >> "$report"

echo "" >> "$report"
echo "7. Most Recent Logins:" >> "$report"
last -n 5 >> "$report"

echo "" >> "$report"
echo "Report generated successfully."
echo "Saved report as: $report"