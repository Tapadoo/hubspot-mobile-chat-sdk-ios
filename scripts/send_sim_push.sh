#!/bin/bash
#
# send_sim_push.sh
#
# Sends a mock APNs push notification (with a Hubspot chat payload) to the
# currently booted iOS Simulator, using `xcrun simctl push`.
#
# Usage:
#   ./scripts/send_sim_push.sh <badge-count>
#
# Example:
#   ./scripts/send_sim_push.sh 5

set -euo pipefail

BUNDLE_ID="com.hubspot.mobilesdk.HubspotDemo"

# Placeholder values - adjust as needed for local testing
PORTAL_ID="12345678"
CHATFLOW_ID="987654321"
THREAD_ID="1"
CHATFLOW_PARAM="support"

if [ $# -lt 1 ]; then
  echo "Usage: $0 <badge-count>"
  exit 1
fi

BADGE_COUNT="$1"

PAYLOAD_FILE=$(mktemp -t hubspot_push_payload.XXXXXX.apns)
trap 'rm -f "$PAYLOAD_FILE"' EXIT

cat > "$PAYLOAD_FILE" <<EOF
{
  "aps": {
    "alert": {
      "title": "New chat message",
      "body": "$BADGE_COUNT unread messages"
    },
    "sound": "default",
    "badge": $BADGE_COUNT
  },
  "hsPortalId": "$PORTAL_ID",
  "hsChatflowId": "$CHATFLOW_ID",
  "hsThreadId": "$THREAD_ID",
  "hsChatflowParam": "$CHATFLOW_PARAM"
}
EOF

echo "Sending push to booted simulator (badge: $BADGE_COUNT)..."
xcrun simctl push booted "$BUNDLE_ID" "$PAYLOAD_FILE"
