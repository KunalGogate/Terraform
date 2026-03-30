provider "aws" {
  region = "us-east-1"
}

module "rds" {
  source = "../../"

  identifier    = "prod-app-db"
  engine        = "postgres"
  engine_version = "15"
  instance_class = "db.r6g.large"

  allocated_storage = 100
  storage_type      = "gp3"

  database_name   = "production"
  master_username = "dbadmin"
  master_password = var.db_password
  port            = 5432

  multi_az            = true
  deletion_protection = true
  skip_final_snapshot = false

  vpc_id     = "vpc-xxxxxxxx"
  subnet_ids = ["subnet-xxxxxxxx", "subnet-yyyyyyyy", "subnet-zzzzzzzz"]

  allowed_security_group_ids = ["sg-app-servers"]

  backup_retention_period      = 30
  performance_insights_enabled = true
  cloudwatch_log_exports       = ["postgresql", "upgrade"]

  parameter_group_family = "postgres15"
  parameters = [
    { name = "log_connections", value = "1" },
    { name = "log_disconnections", value = "1" },
    { name = "log_min_duration_statement", value = "1000" }
  ]

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}

variable "db_password" {
  type      = string
  sensitive = true
}
