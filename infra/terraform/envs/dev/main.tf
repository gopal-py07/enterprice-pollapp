terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "stack" {
  source = "../../modules/ecs_stack"

  project_name          = var.project_name
  environment           = "dev"
  aws_region            = var.aws_region
  vpc_cidr              = var.vpc_cidr
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  container_port        = var.container_port
  desired_count         = var.desired_count
  cpu                   = var.cpu
  memory                = var.memory
  health_check_path     = var.health_check_path
  db_name               = var.db_name
  db_username           = var.db_username
  db_password           = var.db_password
  db_allocated_storage  = var.db_allocated_storage
  db_instance_class     = var.db_instance_class
  allowed_cidr_blocks   = var.allowed_cidr_blocks
}

