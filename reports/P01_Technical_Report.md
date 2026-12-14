
# Practical 01: Linux System Inventory and Configuration Audit

## 1. Problem Analysis and Requirements

### Problem Analysis

Linux system administrators need system information to monitor hardware resources, operating system details, network configuration, and system availability.

Manually collecting this information takes time. This practical develops a Bash utility to automatically collect system information and generate a timestamped system inventory report.

### Requirements

The utility collects the following information:

- Hostname
- Operating system version
- Kernel version
- CPU details
- Memory utilization
- Disk utilization
- Network interfaces and IP addresses
- Logged-in users
- System uptime

### Environment

- Operating System: Ubuntu Linux
- Platform: Windows Subsystem for Linux (WSL2)
- Programming Language: Bash

## 2. Complete Source Code

The complete Bash source code is available in:

`system_inventory.sh`

The script collects the required system information and generates a timestamped inventory report.

## 3. Test Cases and Test Results

The following test cases were executed in the Ubuntu Linux (WSL2) environment to verify the system information collected by the practical.

| Test Case | Command Executed | Actual Result | Status |
|---|---|---|---|
| Test 1 – Hostname | `hostname` | Hostname displayed successfully. | Passed |
| Test 2 – Operating System | `cat /etc/os-release` | Operating system information displayed successfully. | Passed |
| Test 3 – Kernel | `uname -a` | Kernel information displayed successfully. | Passed |
| Test 4 – CPU | `lscpu` | CPU information displayed successfully. | Passed |
| Test 5 – Memory | `free -h` | Memory usage displayed successfully. | Passed |
| Test 6 – Disk | `df -h` | Disk usage displayed successfully. | Passed |
| Test 7 – Network Interfaces | `ip -br addr` | Network interface information displayed successfully. | Passed |
| Test 8 – Logged-in Users | `who` | Logged-in user information command executed successfully. | Passed |
| Test 9 – Uptime | `uptime` | System uptime information displayed successfully. | Passed |

**Test Summary:** 9 test cases passed.

The test cases and results are also documented in `tests/test_cases.md`.

## 4. Error Handling and Debugging Details

During the development and execution of the P01 Linux System Inventory script, the following setup and troubleshooting steps were performed.

### 1. Virtual Machine Setup Issue

- **Problem:** Oracle VirtualBox was not working properly during the Ubuntu environment setup.
- **Solution:** Installed and configured Ubuntu using Windows Subsystem for Linux (WSL2) and continued the practical using the Ubuntu terminal.

### 2. Script Execution Verification

- **Problem:** The script execution needed to be verified to ensure that the system information was collected and the report was generated correctly.
- **Solution:** Verified the script file, executed it using the Bash shell, and checked the generated timestamped report.

## 5. Screenshots and Terminal Execution Evidence

The following screenshots are maintained in the `reports/screenshots/` directory:

1. Script execution.
2. Successful timestamped report generation.
3. Generated system inventory report contents.
4. Test execution results.

These screenshots provide evidence of the practical implementation and successful execution.

## 6. Output

The utility generates a timestamped text file containing the collected Linux system information.

Example output file:

`system_inventory_20261212_172558.txt`

The generated report includes operating system details, kernel information, CPU, memory, disk utilization, network interfaces, logged-in users, and system uptime.

## 7. Conclusion

The Linux System Inventory and Configuration Audit utility was implemented using Bash in the Ubuntu WSL2 environment. It automates the collection of essential system information and generates a timestamped report for system auditing and monitoring.
