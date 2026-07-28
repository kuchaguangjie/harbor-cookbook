#!/bin/bash

REPORT="/output/report.txt"
REWARD_FILE="/logs/verifier/reward.txt"

mkdir -p /logs/verifier

if [ ! -f "$REPORT" ]; then
    echo "FAIL: $REPORT not found"
    echo "0" > "$REWARD_FILE"
    exit 0
fi

SCORE=0
TOTAL=4

if grep -q "=== Top IP ===" "$REPORT"; then
    echo "PASS: Top IP section found"
    SCORE=$((SCORE + 1))
else
    echo "FAIL: Top IP section not found"
fi

if grep -q "192.168.1.100" "$REPORT" && grep -q "5" "$REPORT"; then
    echo "PASS: Correct top IP identified"
    SCORE=$((SCORE + 1))
else
    echo "FAIL: Top IP should be 192.168.1.100 with 5 requests"
fi

if grep -q "=== Status Code Distribution ===" "$REPORT"; then
    echo "PASS: Status Code Distribution section found"
    SCORE=$((SCORE + 1))
else
    echo "FAIL: Status Code Distribution section not found"
fi

if grep -q "200:" "$REPORT" && grep -q "404:" "$REPORT"; then
    echo "PASS: Status codes listed"
    SCORE=$((SCORE + 1))
else
    echo "FAIL: Status codes not properly listed"
fi

REWARD=$(awk -v s="$SCORE" -v t="$TOTAL" 'BEGIN {printf "%.2f", s/t}')
echo "Score: $SCORE / $TOTAL"
echo "$REWARD" > "$REWARD_FILE"