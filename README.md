# Hardened Linux Web Server & Automated Security Audit

## 📌 Project Overview
This project demonstrates the deployment, security hardening, and automated auditing of an **Ubuntu Linux Web Server**. It covers administrative privilege separation, **SSH configuration hardening**, **UFW firewall rule enforcement**, **Nginx web server deployment**, and a custom **Bash automation script** for system health checks and web directory backups.

## 🛠️ Technologies & Tools Used
* **Operating System:** Ubuntu Linux
* **Web Server:** Nginx (`HTTP/80`)
* **Security & Firewall:** OpenSSH Configuration Hardening, UFW (Uncomplicated Firewall), Linux User/Sudo Management
* **Automation:** Bash Shell Scripting (`server-audit.sh`, `tar`, `grep`, `curl`)
## ⚙️ Security & Server Configuration Highlights

### 1. Administrative User & Privilege Separation
* Created a dedicated administrative user (`sysadmin`) and granted `sudo` privileges to avoid operating directly as the `root` user.

### 2. SSH Security Hardening (`/etc/ssh/sshd_config`)
* Changed the default SSH listening port from `22` to **`2222`** to reduce automated brute-force exposure.
* Disabled direct root login (`PermitRootLogin no`).

### 3. Firewall Configuration (UFW)
* Set default policies to **deny all incoming traffic** and **allow all outgoing traffic**.
* Explicitly allowed only required service ports: **`2222/tcp` (SSH)** and **`80/tcp` (Nginx HTTP)**.

### 4. Nginx Web Server Deployment
* Installed, enabled, and started the **Nginx** web service.
* Deployed a custom HTML landing page served over `http://localhost`.

### 5. Automated Security Audit & Backup Script (`server-audit.sh`)
* Built a Bash script to verify `sysadmin` group membership, inspect hardened SSH directives, check Nginx service status, and create dated `.tar.gz` backups of `/var/www/html`.
*(See full script in [`server-audit.sh`](server-audit.sh))*

## ✅ Verification & Live Output
Verified live web server rendering in the browser alongside the automated Bash security and backup audit output in the terminal:

![Linux Server and Web Verification](linux-server-verification.png)

## 📂 Repository Files
* [`server-audit.sh`](server-audit.sh) — Automated Bash script for security configuration auditing and web backup.
* [`linux-server-verification.png`](linux-server-verification.png) — Screenshot showing the live Nginx web page and terminal audit execution.
