# Security Audit Automation

A Python and Bash automation pipeline for system security auditing. Combines Python security analysis with Bash automation for scheduled reporting.

## 🔍 Features

**Python Security Scanner (`security_report.py`):**
- Detects world-writable files in /tmp
- Checks for empty/locked passwords
- Analyzes SSH configuration
- Generates formatted security reports

**Bash Automation Wrapper (`run_security_audit.sh`):**
- Automates report generation
- Saves timestamped reports
- Maintains report history
- Provides summary statistics
- Creates symlinks to latest report

## 📋 Requirements

- Python 3.6+
- Bash 4.0+
- sudo access (for full security checks)
- Linux/Unix system

## 🚀 Installation
```bash
# Clone or download the scripts
chmod +x security_report.py
chmod +x run_security_audit.sh
```

## 💻 Usage

### Run Security Audit
```bash
./run_security_audit.sh
```

The script will:
1. Check for required files
2. Create reports directory (`~/security_reports/`)
3. Run Python security analysis
4. Save timestamped report
5. Display summary
6. Ask if you want to view the report

### View Latest Report
```bash
cat ~/security_reports/latest_report.txt
```

### Run Python Script Directly
```bash
sudo python3 security_report.py
```

## 📊 Sample Output
```
==========================================
   AUTOMATED SECURITY AUDIT SYSTEM
==========================================

[1/5] Checking if Python script exists...
✓ Python script found

[2/5] Creating reports directory...
✓ Reports directory: /home/user/security_reports

[3/5] Running security analysis...
✓ Security analysis complete

[4/5] Creating link to latest report...
✓ Latest report link created

[5/5] Generating summary...

==========================================
         AUDIT SUMMARY
==========================================
Report saved: security_report_2026-03-12_17-15-30.txt
Latest report: latest_report.txt

Issues found: 4
Checks passed: 2

Report size: 2.1K
==========================================
```

## 🔒 Security Checks Performed

### World-Writable Files
Scans `/tmp` for files with write permissions for all users (potential security risk).

### Empty Passwords
Checks `/etc/shadow` for users with empty or locked passwords (requires sudo).

### SSH Configuration
Analyzes `/etc/ssh/sshd_config` for:
- Root login enabled
- Password authentication enabled

## 📁 File Structure
```
.
├── security_report.py          # Python security scanner
├── run_security_audit.sh       # Bash automation wrapper
├── README.md                    # Documentation
└── ~/security_reports/          # Generated reports (created on first run)
    ├── security_report_YYYY-MM-DD_HH-MM-SS.txt
    └── latest_report.txt -> [latest report symlink]
```

## ⏰ Scheduling (Optional)

Schedule automatic security audits with cron:
```bash
# Edit crontab
crontab -e

# Run daily at 2 AM
0 2 * * * /path/to/run_security_audit.sh

# Run every Monday at 9 AM
0 9 * * 1 /path/to/run_security_audit.sh
```

## 🛠️ How It Works

1. **Bash wrapper** validates environment and creates directory structure
2. **Python scanner** performs security checks using os module
3. **Results** are formatted and saved to timestamped file
4. **Symlink** points to latest report for easy access
5. **Summary** displays issue count and report location

## 📚 Learning Objectives

**Skills demonstrated:**
- Python system programming
- Bash scripting automation
- File I/O and permissions
- Process integration (Python + Bash)
- Report generation
- Error handling

## ⚠️ Notes

- Requires sudo for `/etc/shadow` access
- Some checks may require root permissions
- Scans are read-only (non-invasive)
- Reports stored locally only

## 🎯 Day 13-14 of 90-Day Cloud Security Engineer Journey

**Week 2 Project - Automation & Scripting**

## 📜 License

Free to use for educational and security purposes.
