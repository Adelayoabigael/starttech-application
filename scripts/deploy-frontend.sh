#!/usr/bin/env bash
set -euo pipefail

: "${S3_BUCKET_NAME:?S3_BUCKET_NAME is required}"
: "${CLOUDFRONT_DISTRIBUTION_ID:?CLOUDFRONT_DISTRIBUTION_ID is required}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"
cd "${SCRIPT_DIR}/../frontend"

npm ci
npm audit --audit-level=high || true
VITE_API_BASE_URL="" npm run build

aws s3 sync dist/ "s3://${S3_BUCKET_NAME}" --delete
aws cloudfront create-invalidation --distribution-id "${CLOUDFRONT_DISTRIBUTION_ID}" --paths "/*"
echo "Frontend deployed and CloudFront cache invalidated."
