
# P01 – Test Cases and Test Results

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

**Test Summary:** 9 test cases documented as passed.

**Environment:** Ubuntu Linux on WSL2.
