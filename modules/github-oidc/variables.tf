variable "github_owner" {
  description = "GitHub account or organization"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name"
  type        = string
}

variable "github_branch" {
  description = "Authorized GitHub branch"
  type        = string
  default     = "main"
}

variable "github_owner_id" {
  description = "Immutable GitHub owner ID"
  type        = string
}

variable "github_repo_id" {
  description = "Immutable GitHub repository ID"
  type        = string
}

variable "role_name" {
  description = "IAM role name for GitHub Actions"
  type        = string
  default     = "proj4-github-actions-role"
}

variable "tags" {
  description = "AWS resource tags"
  type        = map(string)
  default     = {}
}
