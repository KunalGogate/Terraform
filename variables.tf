variable "identifier" { type = string }
variable "engine" { type = string; default = "mysql" }
variable "engine_version" { type = string; default = "8.0" }
variable "instance_class" { type = string; default = "db.t3.micro" }
variable "allocated_storage" { type = number; default = 20 }
variable "storage_type" { type = string; default = "gp3" }
variable "database_name" { type = string }
variable "master_username" { type = string; default = "admin" }
variable "master_password" { type = string; sensitive = true }
variable "port" { type = number; default = 3306 }
variable "multi_az" { type = bool; default = false }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "allowed_security_group_ids" { type = list(string); default = [] }
variable "allowed_cidr_blocks" { type = list(string); default = [] }
variable "backup_retention_period" { type = number; default = 7 }
variable "deletion_protection" { type = bool; default = true }
variable "skip_final_snapshot" { type = bool; default = false }
variable "performance_insights_enabled" { type = bool; default = false }
variable "cloudwatch_log_exports" { type = list(string); default = [] }
variable "parameter_group_family" { type = string; default = "mysql8.0" }
variable "parameters" { type = list(object({ name = string, value = string, apply_method = optional(string, "immediate") })); default = [] }
variable "tags" { type = map(string); default = {} }
