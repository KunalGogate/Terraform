module "rds" {
  source = "./modules/rds"

  identifier    = var.identifier
  engine        = var.engine
  engine_version = var.engine_version
  instance_class = var.instance_class

  allocated_storage = var.allocated_storage
  storage_type      = var.storage_type

  database_name   = var.database_name
  master_username = var.master_username
  master_password = var.master_password
  port            = var.port

  multi_az  = var.multi_az
  vpc_id    = var.vpc_id
  subnet_ids = var.subnet_ids

  allowed_security_group_ids = var.allowed_security_group_ids
  allowed_cidr_blocks        = var.allowed_cidr_blocks

  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot

  performance_insights_enabled = var.performance_insights_enabled
  cloudwatch_log_exports       = var.cloudwatch_log_exports

  parameter_group_family = var.parameter_group_family
  parameters             = var.parameters

  tags = var.tags
}
