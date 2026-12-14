#!/bin/bash
# Test script to simulate a Satellite repo sync webhook to EDA
#
# Usage: ./testdata/test_eda_webhook.sh <eda_host> [port]
#
# Prerequisites:
#   - EDA rulebook activation must be running
#   - The webhook listener must be accessible on the specified host:port
#
# What this tests:
#   - EDA receives the webhook payload
#   - The rulebook condition matches on event_type == "actions.katello.repository.sync"
#   - The configured workflow template is triggered
#
# Verify: check EDA Controller UI for rulebook activation history,
#         and AAP Controller for a launched workflow job.

EDA_HOST="${1:?Usage: $0 <eda_host> [port]}"
EDA_PORT="${2:-5000}"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Sending test webhook to ${EDA_HOST}:${EDA_PORT}..."

curl -s -X POST \
  "http://${EDA_HOST}:${EDA_PORT}/endpoint" \
  -H "Content-Type: application/json" \
  -d @"${SCRIPT_DIR}/test_eda_webhook_payload.json"

echo ""
echo "Webhook sent. Check EDA activation history and AAP workflow jobs."
