variable "cluster_name" { type = string }
variable "service_name" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "container_image" { type = string }
variable "container_port" { type = number; default = 80 }
variable "cpu" { type = number; default = 256 }
variable "memory" { type = number; default = 512 }
variable "desired_count" { type = number; default = 2 }
variable "assign_public_ip" { type = bool; default = false }
variable "environment_variables" { type = map(string); default = {} }
variable "secrets" { type = map(string); default = {} }
variable "health_check_command" { type = string; default = "" }
variable "log_retention_days" { type = number; default = 30 }
variable "enable_container_insights" { type = bool; default = true }
variable "alb_security_group_id" { type = string; default = "" }
variable "target_group_arn" { type = string; default = "" }
variable "health_check_grace_period" { type = number; default = 60 }
variable "enable_autoscaling" { type = bool; default = false }
variable "min_count" { type = number; default = 1 }
variable "max_count" { type = number; default = 10 }
variable "cpu_scaling_target" { type = number; default = 70 }
variable "tags" { type = map(string); default = {} }
