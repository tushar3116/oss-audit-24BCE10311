# Vityarthi Open Source Project

**Author:** Tushar Kumar Gupta
**Registration No:** 24BCE10311
**Course:** Open Source Software | OSS NGMC Capstone Project

This repository contains a collection of five Bash scripts developed as part of an Open Source Software Capstone Project. The project is designed to audit system properties, verify open-source package installations (specifically focusing on **Python**), analyze log files, and celebrate the philosophy of open source.

## Project Structure

### 1. Script 1: System Identity Report
(`script1_system_identity.sh`)
Displays a comprehensive system overview, including the Linux Distribution, Kernel version, current logged-in user, and uptime. It also explains the significance of the GNU General Public License v2 (GPL v2) that protects the operating system.

### 2. Script 2: FOSS Package Inspector
(`script2_package_inspector.sh`)
Verifies if the target software (`Python`) is installed across RPM-based and Debian-based systems, or directly via the system PATH. It outputs package metadata, such as the version and license (Python Software Foundation License), alongside an educational note on open-source philosophy.

### 3. Script 3: Disk and Permission Auditor
(`script3_disk_permission_auditor.sh`)
Iterates through essential system directories (e.g., `/etc`, `/var/log`, `/home`) to report their permissions, ownership, and sizes. It conducts a dedicated audit of Python-specific configurations (like `/etc/python3` and `~/.python_history`) and emphasizes the importance of transparent permissions in Linux.

### 4. Script 4: Log File Analyzer
(`script4_log_analyzer.sh`)
A utility script that parses error logs and counts keyword matches (defaulting to the case-insensitive keyword `"python"`). If the specified log file is missing, the script gracefully falls back to checking common Python app log environments (like Apache/Nginx error logs or local `app.log`s).

### 5. Script 5: Open Source Manifesto Generator
(`script5_manifesto_generator.sh`)
An interactive CLI script that greets the user and asks three thought-provoking questions about their daily open-source usage and building goals. It automatically generates a personalized, time-stamped "Open Source Manifesto" text file encouraging sharing code via Python projects. 

---

## How to Execute

1. Make sure all scripts are executable. If they are not, run:
   ```bash
   chmod +x script*.sh
   ```
2. Run any script individually. For example:
   ```bash
   ./script1_system_identity.sh
   ```
