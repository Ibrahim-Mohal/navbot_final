#!/bin/bash
# netreport.sh - Reports host network info, connectivity checks, and open ports

echo "Host: $(hostname)"
echo "IPs: $(hostname -I)"
gw=$(ip route | awk '/default/ {print $3}')
echo "Gateway: $gw"

failed=0

if ping -c 1 -W 2 "$gw" > /dev/null 2>&1; then
  echo "Ping Gateway ($gw): OK"
else
  echo "Ping Gateway ($gw): FAIL"
  failed=1
fi

if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
  echo "Ping 8.8.8.8: OK"
else
  echo "Ping 8.8.8.8: FAIL"
  failed=1
fi

if getent hosts google.com > /dev/null 2>&1; then
  echo "DNS google.com: OK"
else
  echo "DNS google.com: FAIL"
  failed=1
fi

tcp_count=$(ss -tln | tail -n +2 | wc -l)
echo "Listening TCP sockets: $tcp_count"

if ss -tln | grep -q ":22 "; then
  echo "Port 22 (SSH): LISTENING"
else
  echo "Port 22 (SSH): CLOSED"
fi

if ss -tln | grep -q ":80 "; then
  echo "Port 80 (HTTP): LISTENING"
else
  echo "Port 80 (HTTP): CLOSED"
fi

exit $failed
