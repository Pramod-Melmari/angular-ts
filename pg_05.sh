#!bin/bash
check_directory() {
    dir="$1"

    if [ -d "$dir" ]; then
        echo "----------------"
        echo "Directory: $dir"
        echo "Status: Exists"

        file_count=$(find "$dir" -type f | wc -l)
        echo "Number of files: $file_count"

        usage=$(du -sh "$dir" | cut -f1)
        echo "Disk usage: $usage"

        size_mb=$(du -sm "$dir" | cut -f1)

        if [ "$size_mb" -lt 100 ]; then
            echo "Size category: Small (< 100 MB)"
        elif [ "$size_mb" -le 1024 ]; then
            echo "Size category: Medium (100 MB - 1 GB)"
        else
            echo "Size category: Large (> 1 GB)"
        fi
    else
        echo "Directory: $dir"
        echo "Status: Does not exist"
    fi
}

for directory in "$@"; do
    check_directory "$directory"
done

