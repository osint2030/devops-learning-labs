#!/bin/bash

# System Audit Script
# HW_L1_01_Linux
# Author: Alireza Asadi

AUDIT_DIR="$HOME/exam_results/audit"


# ==========================
# 1. Prepare Environment
# ==========================

mkdir -p "$AUDIT_DIR"

echo "# Notes File" > "$AUDIT_DIR/notes.txt"

echo "# Current Working Directory" > "$AUDIT_DIR/cwd.txt"
pwd >> "$AUDIT_DIR/cwd.txt"


# ==========================
# 2. User Accounts Analysis
# ==========================

echo "# All System Users" > "$AUDIT_DIR/users.txt"
cut -d: -f1 /etc/passwd >> "$AUDIT_DIR/users.txt"


echo "# Users With Bash Shell" > "$AUDIT_DIR/users_bash.txt"
grep "/bin/bash" /etc/passwd | cut -d: -f1 >> "$AUDIT_DIR/users_bash.txt"


echo "# Preview Shell Replacement bash to zsh" > "$AUDIT_DIR/preview_shell.txt"
sed 's#/bin/bash#/usr/bin/zsh#g' /etc/passwd | head -5 >> "$AUDIT_DIR/preview_shell.txt"


# ==========================
# 3. System Information
# ==========================

echo "# System Kernel Information" > "$AUDIT_DIR/sysinfo.txt"
uname -a >> "$AUDIT_DIR/sysinfo.txt"

echo "# System Architecture" >> "$AUDIT_DIR/sysinfo.txt"
arch >> "$AUDIT_DIR/sysinfo.txt"


echo "# First 3 and Last 2 Lines of /etc/group" > "$AUDIT_DIR/summary_group.txt"
head -3 /etc/group >> "$AUDIT_DIR/summary_group.txt"
echo "-----" >> "$AUDIT_DIR/summary_group.txt"
tail -2 /etc/group >> "$AUDIT_DIR/summary_group.txt"


# ==========================
# 4. Configuration Files and Logs
# ==========================

echo "# Configuration Files in /etc" > "$AUDIT_DIR/files_conf.txt"
find /etc -name "*.conf" 2>/dev/null >> "$AUDIT_DIR/files_conf.txt"


echo "# Top 10 Largest Log Files" > "$AUDIT_DIR/logs_top.txt"
du -ah /var/log 2>/dev/null | sort -rh | head -10 >> "$AUDIT_DIR/logs_top.txt"


# ==========================
# 5. Permission Management
# ==========================

cp /etc/hosts "$AUDIT_DIR/hosts.bak"

chmod 600 "$AUDIT_DIR/hosts.bak"


echo "# Hosts File Permission" > "$AUDIT_DIR/hosts_perm.txt"
ls -l "$AUDIT_DIR/hosts.bak" >> "$AUDIT_DIR/hosts_perm.txt"


# ==========================
# 6. Cleanup
# ==========================

# Disabled for submission
# Keeping all generated txt files visible for review

# find "$AUDIT_DIR" -name "*.txt" \
# ! -name "notes.txt" \
# ! -name "hosts_perm.txt" \
# -delete


echo "System Audit Completed Successfully"
echo "Reports saved in: $AUDIT_DIR"