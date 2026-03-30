module "ecs" {
  source = "./modules/ecs"

  cluster_name    = var.cluster_name
  service_name    = var.service_name
  vpc_id          = var.vpc_id
  subnet_ids      = var.subnet_ids
  container_image = var.container_image
  container_port  = var.container_port
  cpu             = var.cpu
  memory          = var.memory
  desired_count   = var.desired_count
  assign_public_ip = var.assign_public_ip

  environment_variables = var.environment_variables
  secrets               = var.secrets

  alb_security_group_id = var.alb_security_group_id
  target_group_arn      = var.target_group_arn

  enable_autoscaling = var.enable_autoscaling
  min_count          = var.min_count
  max_count          = var.max_count

  tags = var.tags
}
