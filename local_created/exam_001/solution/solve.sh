#!/bin/bash
set -euo pipefail

INPUT_LOG="/data/access.log"
OUTPUT_REPORT="/output/report.txt"

mkdir -p /output

echo "=== Top IP ===" > "$OUTPUT_REPORT"
awk '{print $1}' "$INPUT_LOG" | sort | uniq -c | sort -rn | head -1 | awk '{print $2": "$1" requests"}' >> "$OUTPUT_REPORT"

echo "" >> "$OUTPUT_REPORT"
echo "=== Status Code Distribution ===" >> "$OUTPUT_REPORT"
awk '{print $9}' "$INPUT_LOG" | sort | uniq -c | sort -rn | awk '{print $2": "$1}' >> "$OUTPUT_REPORT"