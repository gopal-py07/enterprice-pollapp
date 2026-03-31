# AWS Deployment Guide (dev/uat/prod)

## 1) What this setup includes
- Terraform module for ECS Fargate + ALB + RDS + ECR + VPC
- Environment folders:
  - `infra/terraform/envs/dev`
  - `infra/terraform/envs/uat`
  - `infra/terraform/envs/prod`
- ECS deployment workflow:
  - `.github/workflows/aws-ecs-deploy.yml`

## 2) Prerequisites
- AWS account and IAM user with permissions for ECS, ECR, RDS, VPC, IAM, CloudWatch
- Terraform 1.5+
- Docker installed
- GitHub repository secrets configured

## 3) Terraform apply per environment
Run these commands from repository root.

```powershell
cd infra/terraform/envs/dev
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

Repeat the same for `uat` and `prod` folders.

## 4) GitHub Secrets to configure
Set these in repository secrets:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION`
- `ECR_REPOSITORY`

Set these in GitHub Environments (`dev`, `uat`, `prod`):
- `ECS_CLUSTER`
- `ECS_SERVICE`

## 5) Update task definition template
Edit `deploy/ecs/task-definition.json`:
- `executionRoleArn`
- `taskRoleArn`
- `DB_HOST`
- `DB_PASSWORD`
- `awslogs-region`

## 6) Deployment flow
- Push to `develop` -> deploys `dev`
- Push to `release/*` -> deploys `uat`
- Push to `main`/`master` -> deploys `prod`
- Manual deploy is available via workflow dispatch

## 7) First production hardening tasks
- Move DB password to AWS Secrets Manager
- Use HTTPS listener (ACM certificate) on ALB
- Add CloudWatch alarms + SNS notifications
- Add GitHub environment protection rules for prod

