variable "service_name" { type = string }
variable "ecr_max_images" { type = number; default = 20 }
variable "force_delete_ecr" { type = bool; default = false }
variable "create_cicd_user" { type = bool; default = false }
variable "use_github_oidc" { type = bool; default = true }
variable "github_repo" { type = string; default = "" ; description = "Format: owner/repo" }
variable "tags" { type = map(string); default = {} }
