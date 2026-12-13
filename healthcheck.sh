#!/bin/bash
# healthcheck.sh - Checks whether apache2 and cron services are active

failures=0
for svc in apache2 cron; do
  now=$(date '+%F %T')
  if systemctl is-active --quiet "$svc"; then
    echo "$now OK $svc"
  else
    echo "$now FAIL $svc"
    failures=$((failures + 1))
  fi
done

if [ "$failures" -eq 0 ]; then
  exit 0
else
  exit 1
fi
# Status check added
