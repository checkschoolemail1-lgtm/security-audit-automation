#!/usr/bin/env python3
"""
Security Report Generator
Day 13-14 - Week 2 of 90-Day Plan

Scans system for common security issues:
- World-writable files
- Empty passwords
- SSH configuration risks

Author: checkschoolemail1-lgtm
Date: March 2026
"""
import os
import sys
from datetime import datetime

def check_world_writable_files(directory="/tmp"):
    """Find world-writable files (security risk)"""
    writable_files = []

    try:
        for root, dirs, files in os.walk(directory):
            for filename in files:
                filepath = os.path.join(root, filename)
                try:
                    # Check if file is world-writable (permissions 002)
                    if os.path.isfile(filepath):
                        mode = os.stat(filepath).st_mode
                        if mode & 0o002:  # World writable
                            writable_files.append(filepath)
                except:
                    pass
    except:
        pass

    return writable_files

def check_empty_passwords():
    suspicious_users = []

    try:
        with open("/etc/shadow", "r") as f:
            for line in f:
                parts = line.strip().split(":")
                if len(parts) >= 2:
                    username = parts[0]
                    password_hash = parts[1]

                    # Check for empty or locked passwords
                    if password_hash in ["", "!", "*"]:
                        suspicious_users.append(username)
    except PermissionError:
        return ["ERROR: Need root access to check /etc/shadow"]
    except:
        return ["ERROR: Could not read password file"]

    return suspicious_users

def check_ssh_config():
    """Check SSH configuration for security issues"""
    issues = []
    ssh_config = "/etc/ssh/sshd_config"

    try:
        with open(ssh_config, "r") as f:
            content = f.read()

            # Check if root login is permitted
            if "PermitRootLogin yes" in content:
                issues.append("Root login is ENABLED (security risk)")

            # Check if password authentication is enabled
            if "PasswordAuthentication yes" in content:
                issues.append("Password authentication ENABLED (recommend key-based)")
    except:
        issues.append("Could not read SSH config")

    return issues

def generate_report():
    """Generate complete security report"""

    print("=" * 60)
    print(" " * 15 + "SECURITY REPORT")
    print("=" * 60)
    print(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("=" * 60)
    print()

    # Check 1: World-writable files
    print("--- WORLD-WRITABLE FILES CHECK ---")
    writable = check_world_writable_files("/tmp")
    if writable:
        print(f"ound {len(writable)} world-writable files in /tmp")
        print("First 5:")
        for f in writable[:5]:
            print(f"  - {f}")
    else:
        print("✓ No world-writable files found in /tmp")
    print()

    # Check 2: Empty passwords
    print("--- EMPTY PASSWORD CHECK ---")
    users = check_empty_passwords()
    if users and not users[0].startswith("ERROR"):
        print(f"ound {len(users)} users with empty/locked passwords:")
        for user in users[:10]:
            print(f"  - {user}")
    elif users and users[0].startswith("ERROR"):
        print(f"users[0]}")
    else:
        print("✓ No users with empty passwords")
    print()

    # Check 3: SSH configuration
    print("--- SSH CONFIGURATION CHECK ---")
    ssh_issues = check_ssh_config()
    if ssh_issues:
        print(f"Found {len(ssh_issues)} SSH configuration issues:")
        for issue in ssh_issues:
            print(f"  - {issue}")
    else:
        print("✓ SSH configuration looks secure")
    print()

    print("=" * 60)
    print(" " * 15 + "REPORT COMPLETE")
    print("=" * 60)

if __name__ == "__main__":
    generate_report()
