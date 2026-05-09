#!/bin/bash
VT_API_KEY="PASTE_YOUR_KEY_HERE"
read -p "Enter SHA-256 hash to check: " HASH
echo "[VT] Querying VirusTotal..."
RESPONSE=$(curl -s --request GET \
    --url "https://www.virustotal.com/api/v3/files/${HASH}" \
    --header "x-apikey: ${VT_API_KEY}")
FLAGGED=$(echo "$RESPONSE" | jq -r '.data.attributes.last_analysis_stats.malicious // 0')
TOTAL=$(echo "$RESPONSE" | jq -r '([.data.attributes.last_analysis_stats | to_entries[].value] | add) // 0')
MALWARE=$(echo "$RESPONSE" | jq -r '.data.attributes.popular_threat_classification.suggested_threat_label // "Unknown"')
echo "[VT] Engines flagged : $FLAGGED / $TOTAL"
echo "[VT] Malware name    : $MALWARE"
if [[ "$FLAGGED" -ge 10 ]]; then
    echo "[VT] Verdict         : MALICIOUS"
elif [[ "$FLAGGED" -ge 3 ]]; then
    echo "[VT] Verdict         : SUSPICIOUS"
else
    echo "[VT] Verdict         : CLEAN"
fi
