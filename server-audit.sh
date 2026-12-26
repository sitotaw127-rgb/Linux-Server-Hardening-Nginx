#!/bin/bash
clear
echo "=========================================="
echo "  Linux Server Security & Health Audit"
echo "=========================================="
date
echo "--- 1. Admin User (sysadmin) ---"
id sysadmin
echo "--- 2. SSH Hardening Configuration ---"
cat /etc/ssh/sshd_config
echo "--- 3. Configured UFW Firewall Rules ---"
sudo grep -E "### tuple ###" /etc/ufw/user.rules
echo "--- 4. Nginx Web Server Status ---"
sudo service nginx status
echo "--- 5. Automated Web Directory Backup ---"
sudo tar -czf ~/web-backup-$(date +%F).tar.gz /var/www/html
ls -lh ~/web-backup-*.tar.gz
echo "=========================================="
echo "Audit & Backup Completed Successfully!"
