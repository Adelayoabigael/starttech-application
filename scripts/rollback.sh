#!/usr/bin/env bash
set -euo pipefail

aws eks update-kubeconfig --region "${AWS_REGION:-us-east-1}" --name starttech-cluster
kubectl rollout undo deployment/backend-api
kubectl rollout status deployment/backend-api --timeout=300s
echo "Rollback completed successfully."
