variable "github_owner" {
  description = "GitHub account or organization"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository"
  type        = string
}

variable "github_branch" {
  description = "GitHub deployment branch"
  type        = string
  default     = "main"
}

variable "github_owner_id" {
  description = "GitHub owner numeric ID"
  type        = string
}

variable "github_repo_id" {
  description = "GitHub repository numeric ID"
  type        = string
}
