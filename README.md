# Automated Intrusion Detection System (IDS)

A shell-based Intrusion Detection System developed for CS253. The project analyzes Linux authentication logs, detects potential brute-force attacks, generates firewall blocking rules, and provides security reports.

## Features

* Log sanitization and normalization
* Detection of suspicious IP addresses based on failed login attempts
* Whitelist support to prevent trusted hosts from being blocked
* Automatic firewall rule generation
* Target port analysis
* Hourly attack timeline generation

## Project Structure

```text
.
├── sanitize.sh
├── detect.sh
├── report.sh
├── timeline.sh
├── auth.log
├── whitelist.txt
├── clean_log.csv
├── firewall_rules.sh
└── README.md
```

## Requirements

* Linux environment
* Bash
* sed
* awk
* grep
* sort
* uniq

## Task 1: Log Sanitization

`sanitize.sh` cleans and standardizes raw authentication logs.

### Operations Performed

* Removes corrupted log entries containing `[CORRUPT-DATA]`
* Replaces privileged usernames (`root` and `admin`) with `SYS_ADMIN`
* Converts all pipe (`|`) delimiters to commas (`,`)

### Usage

```bash
bash sanitize.sh auth.log
```

### Output

```text
clean_log.csv
```

## Task 2: Brute Force Detection

`detect.sh` identifies IP addresses responsible for excessive failed login attempts.

### Detection Logic

* Counts failed password attempts per IP address
* Flags IPs with more than 10 failed attempts
* Checks each suspect IP against the whitelist
* Generates firewall rules for non-whitelisted attackers

### Usage

```bash
bash detect.sh clean_log.csv whitelist.txt firewall_rules.sh
```

### Example Output

```bash
iptables -A INPUT -s 192.168.1.100 -j DROP # Blocked after 20 failed attempts
iptables -A INPUT -s 45.33.22.11 -j DROP # Blocked after 13 failed attempts
```

## Task 3: Port Analysis Report

`report.sh` analyzes which ports are being targeted by failed login attempts.

### Usage

```bash
bash report.sh clean_log.csv
```

### Sample Output

```text
Target Port Analysis
--------------------
Port 22   : 33 attempts
Port 443  : 1 attempts
Port 8080 : 15 attempts
```

## Task 4: Threat Timeline

`timeline.sh` provides an hourly breakdown of failed login attempts.

### Usage

```bash
bash timeline.sh clean_log.csv
```

### Sample Output

```text
Hour 09: 33 failed attempts
Hour 10: 16 failed attempts
```

## Workflow

```text
auth.log
   │
   ▼
sanitize.sh
   │
   ▼
clean_log.csv
   ├─────────────► report.sh
   ├─────────────► timeline.sh
   │
   ▼
detect.sh
   │
   ▼
firewall_rules.sh
```

## Notes

* Only login failures are considered for attack detection.
* Whitelisted IP addresses are never blocked.
* The firewall script is generated automatically and can be reviewed before execution.
* The solution uses standard shell utilities and is compatible with most Linux distributions.
