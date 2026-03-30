provider "aws" {
  region = "us-east-1"
}

module "rds" {
  source = "../../"

  identifier    = "my-app-db"
  engine        = "mysql"
  engine_version = "8.0"
  instance_class = "db.t3.micro"

  database_name   = "myapp"
  master_username = "admin"
  master_password = var.db_password

  vpc_id     = "vpc-xxxxxxxx"
  subnet_ids = ["subnet-xxxxxxxx", "subnet-yyyyyyyy"]

  allowed_security_group_ids = ["sg-xxxxxxxx"]

  tags = {
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

variable "db_password" {
  type      = string
  sensitive = true
}
