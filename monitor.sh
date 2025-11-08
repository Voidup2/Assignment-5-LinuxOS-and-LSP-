#!/bin/bash
LOG_FILE="/var/log/syslog"
KEYWORD="ERROR"
echo "Scanning $LOG_FILE for '$KEYWORD' entries..."
grep --color=auto -i "$KEYWORD" "$LOG_FILE"
echo "Scan complete."

