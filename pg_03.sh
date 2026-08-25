#!/bin/bash

echo "Top 10 Largest Directories in Home Directory:"

du -sh "$HOME"/* 2>/dev/null | sort -hr | head -10
