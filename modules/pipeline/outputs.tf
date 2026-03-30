output "ecr_repository_url" { value = aws_ecr_repository.this.repository_url }
output "ecr_repository_arn" { value = aws_ecr_repository.this.arn }
output "github_actions_role_arn" { value = var.use_github_oidc ? aws_iam_role.github_actions[0].arn : "" }
output "cicd_access_key_id" { value = var.create_cicd_user ? aws_iam_access_key.cicd[0].id : "" ; sensitive = true }
output "cicd_secret_access_key" { value = var.create_cicd_user ? aws_iam_access_key.cicd[0].secret : "" ; sensitive = true }
