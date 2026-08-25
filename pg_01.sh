#!bin/bash
pdir=$(pwd)
echo "Project Directory: $pdir"
if [ -d "$pdir" ]; then
    echo "Directory exists."
else
    echo "Directory does not exist."
fi

total_files=$(find "$pdir" -type f | wc -l)
echo "Total files: $total_files"

disk_usage=$(du -sh "$pdir" | cut -f1)

echo "Total disk usage: $disk_usage"

echo "Files sorted by modification time:"
ls -lt "$pdir"
