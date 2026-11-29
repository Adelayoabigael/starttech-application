#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${1:?Usage: ./health-check.sh https://cloudfront.net}"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "${ENDPOINT}/api/v1/health")

if [ "$STATUS" -eq 200 ]; then
  echo "Health check passed (HTTP 200) at ${ENDPOINT}/api/v1/health"
else
  echo "Health check failed with HTTP ${STATUS}"
  exit 1
fi
