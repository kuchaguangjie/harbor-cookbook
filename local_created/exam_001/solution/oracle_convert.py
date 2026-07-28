#!/usr/bin/env python3
import re
from collections import Counter

INPUT_LOG = "/data/access.log"
OUTPUT_REPORT = "/output/report.txt"

ip_pattern = re.compile(r'^(\S+)')
status_pattern = re.compile(r'" \d+ (\d{3}) ')

ip_counts = Counter()
status_counts = Counter()

with open(INPUT_LOG, 'r') as f:
    for line in f:
        ip_match = ip_pattern.match(line)
        if ip_match:
            ip_counts[ip_match.group(1)] += 1
        
        status_match = status_pattern.search(line)
        if status_match:
            status_counts[status_match.group(1)] += 1

with open(OUTPUT_REPORT, 'w') as f:
    f.write("=== Top IP ===\n")
    if ip_counts:
        top_ip, count = ip_counts.most_common(1)[0]
        f.write(f"{top_ip}: {count} requests\n")
    
    f.write("\n=== Status Code Distribution ===\n")
    for status, count in sorted(status_counts.items(), key=lambda x: int(x[0])):
        f.write(f"{status}: {count}\n")