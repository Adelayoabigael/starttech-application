#!/usr/bin/env bash
set -euo pipefail

: "${AWS_ACCOUNT_ID:?AWS_ACCOUNT_ID is required}"
AWS_REGION="${AWS_REGION:-us-east-1}"
AWS_DOMAIN="amazonaws.com"
ECR_REPO="starttech-backend-api"
IMAGE_TAG="${1:-$(git rev-parse --short HEAD)}"
ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.${AWS_DOMAIN}"
ECR_URI="${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"
ROOT_DIR="${SCRIPT_DIR}/.."

aws ecr get-login-password --region "${AWS_REGION}" | docker login --username AWS --password-stdin "${ECR_REGISTRY}"

docker build --platform linux/amd64 -t "${ECR_URI}" "${ROOT_DIR}/backend"
docker push "${ECR_URI}"

sed -i.bak "s|image: .*|image: ${ECR_URI}|g" "${ROOT_DIR}/k8s/deployment.yaml" && rm -f "${ROOT_DIR}/k8s/deployment.yaml.bak"

aws eks update-kubeconfig --region "${AWS_REGION}" --name starttech-cluster
kubectl apply -f "${ROOT_DIR}/k8s/"
kubectl rollout status deployment/backend-api --timeout=300s
