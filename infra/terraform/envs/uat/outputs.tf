output "alb_dns_name" {
  value = module.stack.alb_dns_name
}

output "ecs_cluster_name" {
  value = module.stack.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.stack.ecs_service_name
}

output "ecr_repository_url" {
  value = module.stack.ecr_repository_url
}

output "db_endpoint" {
  value = module.stack.db_endpoint
}

