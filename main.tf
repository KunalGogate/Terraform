module "pipeline" {
  source = "./modules/pipeline"

  service_name     = var.service_name
  ecr_max_images   = var.ecr_max_images
  create_cicd_user = var.create_cicd_user
  use_github_oidc  = var.use_github_oidc
  github_repo      = var.github_repo
  tags             = var.tags
}
