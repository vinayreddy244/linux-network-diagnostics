
#!/usr/bin/env bash

# Linux Network Diagnostics Toolkit
# Performs basic network checks and saves a report.

set -u

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/network_report_$(date +%Y-%m-%d_%H-%M-%S).txt"

# Display output on screen and save it to a report.
exec > >(tee "$REPORT_FILE") 2>&1

PASS=0
FAIL=0

echo "======================================"
echo "     LINUX NETWORK DIAGNOSTICS"
echo "======================================"
echo "Date: $(date)"
echo

# Find the default network interface.
INTERFACE=$(ip route show default | awk 'NR==1 {
    for (i=1; i<=NF; i++)
        if ($i=="dev") print $(i+1)
}')

GATEWAY=$(ip route show default | awk 'NR==1 {print $3}')

IP_ADDRESS=""

if [[ -n "$INTERFACE" ]]; then
    IP_ADDRESS=$(ip -4 -o addr show dev "$INTERFACE" |
        awk 'NR==1 {print $4}')
fi

# Check 1: Network interface
echo "[CHECK 1] Network Interface"

if [[ -n "$INTERFACE" ]] &&
   ip link show "$INTERFACE" | grep -q "state UP"; then
    echo "PASS: Interface $INTERFACE is UP"
    ((PASS+=1))
else
    echo "FAIL: Network interface is not UP"
    ((FAIL+=1))
fi
echo

# Check 2: IP address
echo "[CHECK 2] IP Configuration"

if [[ -n "$IP_ADDRESS" ]]; then
    echo "PASS: IP address assigned: $IP_ADDRESS"
    ((PASS+=1))
else
    echo "FAIL: No IPv4 address found"
    ((FAIL+=1))
fi
echo

# Check 3: Default gateway
echo "[CHECK 3] Gateway Connectivity"

if [[ -n "$GATEWAY" ]] &&
   ping -c 1 -W 2 "$GATEWAY" >/dev/null 2>&1; then
    echo "PASS: Gateway $GATEWAY is reachable"
    ((PASS+=1))
else
    echo "FAIL: Gateway is missing or not responding"
    ((FAIL+=1))
fi
echo

# Check 4: DNS resolution
echo "[CHECK 4] DNS Resolution"

DNS_RESULT=$(getent ahostsv4 google.com | awk 'NR==1 {print $1}')

if [[ -n "$DNS_RESULT" ]]; then
    echo "PASS: DNS resolution successful"
    echo "Resolved address: $DNS_RESULT"
    ((PASS+=1))
else
    echo "FAIL: DNS resolution failed"
    ((FAIL+=1))
fi
echo

# Check 5: HTTPS connectivity
echo "[CHECK 5] HTTPS Port Connectivity"

if nc -z -w 3 google.com 443 >/dev/null 2>&1; then
    echo "PASS: HTTPS port 443 is reachable"
    ((PASS+=1))
else
    echo "FAIL: HTTPS port 443 is not reachable"
    ((FAIL+=1))
fi
echo

# Final summary
echo "======================================"
echo "          DIAGNOSTIC SUMMARY"
echo "======================================"
echo "Passed checks : $PASS"
echo "Failed checks : $FAIL"
echo "Report saved  : $REPORT_FILE"
echo "======================================"

