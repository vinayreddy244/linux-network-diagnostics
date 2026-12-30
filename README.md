
# Linux Network Diagnostics Toolkit

A Bash-based network troubleshooting tool for Linux systems. It automates common network checks and generates timestamped diagnostic reports.

## Project Overview

This project helps IT Operations and Linux Support engineers perform basic network diagnostics through a single script.

## Features

- Network interface status check
- IPv4 address detection
- Default gateway connectivity test
- DNS resolution check
- HTTPS port connectivity test
- PASS/FAIL diagnostic summary
- Automatic timestamped report generation

## Technologies Used

- Ubuntu Linux
- Bash scripting
- iproute2
- GNU utilities
- Netcat
- Git

## Project Structure

```text
linux-network-diagnostics/
├── README.md
├── .gitignore
├── scripts/
│   └── network_diagnostics.sh
└── reports/
```

## Requirements

- Linux operating system
- Bash
- iproute2
- Netcat
- GNU core utilities

On Ubuntu, install Netcat if required:

```bash
sudo apt install netcat-openbsd
```

## Usage

Clone the repository:

```bash
git clone https://github.com/vinayreddy244/linux-network-diagnostics.git
cd linux-network-diagnostics
```

Make the script executable:

```bash
chmod +x scripts/network_diagnostics.sh
```

Run the diagnostics:

```bash
./scripts/network_diagnostics.sh
```

## Sample Output

```text
LINUX NETWORK DIAGNOSTICS

[CHECK 1] Network Interface
PASS: Interface enp0s3 is UP

[CHECK 2] IP Configuration
PASS: IP address assigned: 10.0.2.15/24

[CHECK 3] Gateway Connectivity
PASS: Gateway 10.0.2.2 is reachable

[CHECK 4] DNS Resolution
PASS: DNS resolution successful

[CHECK 5] HTTPS Port Connectivity
PASS: HTTPS port 443 is reachable

DIAGNOSTIC SUMMARY
Passed checks : 5
Failed checks : 0
```

*Sample values are illustrative and depend on the network environment.*

## Troubleshooting Notes

- Interface failure: Check network adapter status and IP configuration.
- Gateway failure: Verify the default route and local network connectivity.
- DNS failure: Check DNS configuration and name resolution.
- HTTPS failure: Check routing, firewall rules and remote port availability.

A failed ping does not always indicate that a host is unavailable because ICMP traffic may be blocked.

## Future Improvements

- Support custom target hostnames
- Add configurable connectivity checks
- Add improved error handling
- Generate structured CSV reports

## Disclaimer

This tool performs basic diagnostic checks. It does not modify network settings or automatically change firewall configurations.
