#!/bin/bash
read -p "Path to file: " FILEPATH
if [[ ! -f "$FILEPATH" ]]; then
    echo "ERROR: File not found!"
    exit 1
fi
echo "File found! Proceeding..."
echo ""
echo "Where did this file come from?"
echo "  1) Phishing Email"
echo "  2) Suspicious Download"
echo "  3) USB / Removable Media"
echo "  4) Other"
read -p "Enter choice [1-4]: " SOURCE_CHOICE
case "$SOURCE_CHOICE" in
    1) SOURCE_LABEL="Phishing Email" ;;
    2) SOURCE_LABEL="Suspicious Download" ;;
    3) SOURCE_LABEL="USB / Removable Media" ;;
    *) SOURCE_LABEL="Other / Unknown" ;;
esac
echo "Source: $SOURCE_LABEL"
