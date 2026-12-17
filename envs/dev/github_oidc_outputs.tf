output "github_actions_role_arn" {

  description = "IAM role ARN for GitHub Actions"

  value = module.github_oidc.github_actions_role_arn
}


output "github_oidc_provider_arn" {

  description = "GitHub OIDC provider ARN"

  value = module.github_oidc.github_oidc_provider_arn
}


output "github_actions_role_name" {

  description = "GitHub Actions IAM role name"

  value = module.github_oidc.github_actions_role_name
}
