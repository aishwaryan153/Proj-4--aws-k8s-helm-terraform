module "github_oidc" {

  source = "../../modules/github-oidc"

  github_owner  = var.github_owner
  github_repo   = var.github_repo
  github_branch = var.github_branch

  github_owner_id = var.github_owner_id
  github_repo_id  = var.github_repo_id

  role_name = "proj4-github-actions-role"

  tags = {
    Project     = "project 4"
    Environment = "learning"
    ManagedBy   = "terraform"
  }
}
