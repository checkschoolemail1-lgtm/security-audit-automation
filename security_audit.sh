#!/bin/bash
#
# Security Audit Automation Script
# Day 13-14 - Week 2 of 90-Day Plan
#
# Automates security scanning workflow:
# - Runs Python security analysis
# - Saves timestamped reports
# - Generates summary statistics
# - Maintains report history
#
# Author: checkschoolemail1-lgtm
# Date: March 2026
#
# Security Audit Automation Script            # Short description for humans
# Runs Python security report and manages output # More detail for humans

echo "=========================================="  # Print top border
echo "   AUTOMATED SECURITY AUDIT SYSTEM"         # Print title
echo "=========================================="  # Print top border
echo ""                                         # Print a blank line for spacing

# Configuration                                # Section label for variables
PYTHON_SCRIPT="./security_report.py"           # Path to the Python script to run
REPORT_DIR="$HOME/security_reports"            # Directory to store reports, under the user's home
TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S')         # Timestamp for unique filenames using current date/time
REPORT_FILE="$REPORT_DIR/security_report_$TIMESTAMP.txt"  # Full path for this run's report file
LATEST_LINK="$REPORT_DIR/latest_report.txt"   # Path for a symlink that will point to the latest report

# Step 1: Check if Python script exists
echo "[1/5] Checking if Python script exists..."  # Informational message
if [ ! -f "$PYTHON_SCRIPT" ]; then               # Test: file does not exist at $PYTHON_SCRIPT
    echo "Error: Python script not found: $PYTHON_SCRIPT"  # Print error if missing
    exit 1                                       # Exit script with status 1 to indicate failure
fi                                              # End of if block
echo "✓ Python script found"                     # Confirm the script exists
echo ""                                         # Blank line for readability

# Step 2: Create reports directory
echo "[2/5] Creating reports directory..."       # Informational message
mkdir -p "$REPORT_DIR"                          # Create the directory and parents if needed; no error if exists
echo "✓ Reports directory: $REPORT_DIR"          # Confirm where reports will be stored
echo ""                                         # Blank line

# Step 3: Run Python security report
echo "[3/5] Running security analysis..."        # Informational message
echo "    This may take a moment..."             # Note that the Python script may need time
# Run Python script and save output
if sudo python3 "$PYTHON_SCRIPT" > "$REPORT_FILE" 2>&1; then  # Run script with sudo, redirect stdout and stderr to file
    echo "✓ Security analysis complete"         # If exit status is 0, print success
else                                            # If exit status is non-zero
    echo "⚠️  Security analysis completed with warnings"  # Print warning but continue
fi                                              # End of if block
echo ""                                         # Blank line

# Step 4: Create symlink to latest report
echo "[4/5] Creating link to latest report..."  # Informational message
ln -sf "$REPORT_FILE" "$LATEST_LINK"            # Create or update a symbolic link named latest_report.txt pointing to the new file
echo "✓ Latest report link created"              # Confirm symlink creation
echo ""                                         # Blank line

# Step 5: Display summary
echo "[5/5] Generating summary..."               # Informational message
echo ""                                         # Blank line

# Count issues found
ERROR_COUNT=$(grep -c "⚠️" "$REPORT_FILE" || echo "0")  # Count lines containing the warning emoji; fallback to 0 if grep fails
SUCCESS_COUNT=$(grep -c "✓" "$REPORT_FILE" || echo "0") # Count lines containing the check emoji; fallback to 0 if grep fails

echo "=========================================="  # Print summary border
echo "         AUDIT SUMMARY"                     # Summary title
echo "=========================================="  # Print summary border
echo "Report saved: $REPORT_FILE"                 # Show full path to the saved report
echo "Latest report: $LATEST_LINK"                # Show path to the symlink for quick access
echo ""                                           # Blank line
echo "Issues found: $ERROR_COUNT"                 # Print number of issues found (from grep)
echo "Checks passed: $SUCCESS_COUNT"              # Print number of checks passed (from grep)
echo ""                                           # Blank line

# Show report size
REPORT_SIZE=$(du -h "$REPORT_FILE" | cut -f1)     # Get human-readable size of the report file and extract the size field
echo "Report size: $REPORT_SIZE"                  # Print the report size
echo ""                                           # Blank line

# Ask if user wants to view report
read -p "View full report now? (y/n): " VIEW_CHOICE  # Prompt the user and store response in VIEW_CHOICE

if [ "$VIEW_CHOICE" = "y" ] || [ "$VIEW_CHOICE" = "Y" ]; then  # If user answered y or Y
    echo ""                                       # Blank line
    cat "$REPORT_FILE"                            # Print the entire report to the terminal
else                                              # If user answered anything else
    echo ""                                       # Blank line
    echo "Report saved. View anytime with:"       # Tell user how to view later
    echo "  cat $LATEST_LINK"                     # Show the command to view the latest report via the symlink
fi  # End of if block

echo ""                                           # Blank line
echo "=========================================="  # Closing border
echo "   AUDIT COMPLETE"                           # Closing message
echo "=========================================="  # Closing border

# Optional: List all previous reports
echo ""                                           # Blank line
echo "Previous reports:"                           # Label for the list
ls -lh "$REPORT_DIR"/*.txt 2>/dev/null | tail -5  # List reports with sizes and dates, suppress errors if none, show last 5 entries
# USAGE:
# Run once:     ./run_security_audit.sh
# Schedule:     Add to crontab for automatic runs
#               Example: 0 2 * * * /path/to/run_security_audit.sh
# View latest:  cat ~/security_reports/latest_report.txt
