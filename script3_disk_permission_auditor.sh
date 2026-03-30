#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor 
# Author: Tushar Kumar Gupta | Reg No: 24BCE10311
# Course: Open Source Software | OSS NGMC Capstone Project
# Description: Loops through key system directories, reports
#              their permissions, owner, group, and disk usage.
#              Also checks Python's config directory specifically.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var" "/opt")

# --- Python-specific config directory (our chosen software) ---
PYTHON_SYSTEM_CONFIG="/etc/python3"
PYTHON_USER_CONFIG="$HOME/.python_history"
PYTHON_GLOBAL_DIR="$HOME/.local/lib/python3"

echo "================================================================"
echo "        Disk and Permission Auditor                             "
echo "================================================================"
echo ""
echo "  Auditing standard system directories using a for loop..."
echo ""
printf "  %-20s %-25s %-10s %-10s\n" "Directory" "Permissions/Owner/Group" "Size" "Status"
echo "  ----------------------------------------------------------------------------"

# ============================================================
# FOR LOOP: Iterate over each directory in the DIRS array
# For each directory: check existence, get permissions, size
# ============================================================
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using ls and awk
        # awk '{print $1, $3, $4}' extracts: perms, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')

        # Get human-readable directory size
        # 2>/dev/null suppresses permission-denied errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "  %-20s %-10s %-8s %-8s %-10s %s\n" \
            "$DIR" "$PERMS" "$OWNER" "$GROUP" "${SIZE:-N/A}" "OK"
    else
        # Directory does not exist on this system
        printf "  %-20s %-25s %-10s %s\n" \
            "$DIR" "N/A" "N/A" "NOT FOUND"
    fi
done

echo ""
echo "================================================================"
echo "  PYTHON-SPECIFIC CONFIGURATION FILE AUDIT"
echo "  (Chosen software: Python)"
echo "================================================================"
echo ""

# ============================================================
# Check Python's system-wide config dir and user config
# This section fulfils the TODO: check software config
# ============================================================

# Check system-wide python config
if [ -e "$PYTHON_SYSTEM_CONFIG" ]; then
    PERMS=$(ls -ld "$PYTHON_SYSTEM_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$PYTHON_SYSTEM_CONFIG" 2>/dev/null | cut -f1)
    echo "  System config : $PYTHON_SYSTEM_CONFIG"
    echo "  Permissions   : $PERMS"
    echo "  Size          : ${SIZE:-tiny}"
    echo ""
else
    echo "  System config ($PYTHON_SYSTEM_CONFIG) : NOT FOUND"
    echo "  (Python may be installed but no system-wide config dir found)"
    echo ""
fi

# Check user-level python config
if [ -e "$PYTHON_USER_CONFIG" ]; then
    PERMS=$(ls -ld "$PYTHON_USER_CONFIG" | awk '{print $1, $3, $4}')
    echo "  User config   : $PYTHON_USER_CONFIG"
    echo "  Permissions   : $PERMS"
else
    echo "  User config ($PYTHON_USER_CONFIG) : NOT FOUND"
    echo "  (Run 'python3' and exit to create history file)"
fi

echo ""
echo "================================================================"
echo "  WHY PERMISSIONS MATTER IN OPEN SOURCE"
echo "================================================================"
echo ""
echo "  Linux permissions are a direct expression of open-source values:"
echo "  - /etc (755): Readable by all — transparency in configuration"
echo "  - /var/log (755/750): Logs visible to admins — auditability"
echo "  - /home (755): Each user owns their space — personal freedom"
echo "  - /tmp (1777): Sticky bit — shared but protected"
echo ""
echo "================================================================"
