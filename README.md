# StartTech Application (`starttech-application`)

Full-stack React + Golang web application deployed on Amazon EKS and S3/CloudFront via GitHub Actions.

## Directory Structure
- `frontend/`: React SPA using relative `/api/*` paths through unified CloudFront distribution.
- `backend/`: Golang REST API (`cmd/api/main.go`) listening on port `8080` with structured JSON stdout logging.
- `k8s/`: Kubernetes `Deployment` (zero-downtime `RollingUpdate`), `Service` (`NodePort` -> `8080`), and AWS ALB `Ingress`.
- `.github/workflows/`: Automated CI/CD pipelines (`frontend-ci-cd.yml` and `backend-ci-cd.yml`).
- `scripts/`: Deployment, health-check, and rollback scripts.

## Required GitHub Secrets
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `S3_BUCKET_NAME`
- `CLOUDFRONT_DISTRIBUTION_ID`
- `REDIS_HOST`
- `MONGO_URI`
- `JWT_SECRET_KEY`
