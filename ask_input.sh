#!/bin/bash
echo "================================"
echo "  PhishReport - Input Collector"
echo "================================"
echo ""
read -p "Your analyst name: " ANALYST_NAME
read -p "Path to suspicious file: " SAMPLE_PATH
read -p "Sender email (press Enter to skip): " SENDER_EMAIL
echo ""
echo "---- You entered ----"
echo "Name    : $ANALYST_NAME"
echo "File    : $SAMPLE_PATH"
echo "Sender  : ${SENDER_EMAIL:-(not provided)}"
