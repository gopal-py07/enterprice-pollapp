# Terraform Layout

- `modules/ecs_stack`: reusable AWS stack (VPC, ALB, ECS Fargate, RDS, ECR)
- `envs/dev`: development environment
- `envs/uat`: user acceptance environment
- `envs/prod`: production environment

## Quick start
```powershell
cd infra/terraform/envs/dev
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

