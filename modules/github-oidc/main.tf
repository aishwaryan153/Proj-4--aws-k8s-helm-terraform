resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]

  tags = var.tags
}

locals {

  legacy_subject = "repo:${var.github_owner}/${var.github_repo}:ref:refs/heads/${var.github_branch}"

  immutable_subject = "repo:${var.github_owner}@${var.github_owner_id}/${var.github_repo}@${var.github_repo_id}:ref:refs/heads/${var.github_branch}"

  allowed_subjects = [
    local.legacy_subject,
    local.immutable_subject
  ]
}

data "aws_iam_policy_document" "github_assume_role" {

  statement {

    effect = "Allow"

    principals {
      type = "Federated"

      identifiers = [
        aws_iam_openid_connect_provider.github.arn
      ]
    }

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    condition {
      test = "StringEquals"

      variable = "token.actions.githubusercontent.com:aud"

      values = [
        "sts.amazonaws.com"
      ]
    }

    condition {
      test = "StringEquals"

      variable = "token.actions.githubusercontent.com:sub"

      values = local.allowed_subjects
    }
  }
}


# ==================================================
# 4. IAM ROLE
# ==================================================

resource "aws_iam_role" "github_actions" {

  name = var.role_name

  description = "GitHub Actions OIDC role for Project 4"

  assume_role_policy = data.aws_iam_policy_document.github_assume_role.json

  tags = var.tags
}
