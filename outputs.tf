output "cluster_name" { value = module.ecs.cluster_name }
output "service_name" { value = module.ecs.service_name }
output "security_group_id" { value = module.ecs.security_group_id }
output "task_role_arn" { value = module.ecs.task_role_arn }
