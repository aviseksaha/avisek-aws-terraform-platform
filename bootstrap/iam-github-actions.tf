# -------------------------------------------------------
# GitHub Actions OIDC — keyless authentication to AWS
# -------------------------------------------------------
# WAF:Security — no static access keys stored in GitHub.
# GitHub's OIDC token is exchanged for short-lived AWS
# credentials scoped to this role on every workflow run.

data "aws_caller_identity" "current" {}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]

  # GitHub's OIDC thumbprint (stable, published by GitHub)
  thumbprint_list = ["6938fd4d98bab03faadb97b34396831e3780aea1"]

  tags = {
    Project   = "aws-terraform-platform"
    ManagedBy = "terraform"
  }
}

# data "aws_iam_policy_document" "github_actions_assume" {
#   statement {
#     effect  = "Allow"
#     actions = ["sts:AssumeRoleWithWebIdentity"]

#     principals {
#       type        = "Federated"
#       identifiers = [aws_iam_openid_connect_provider.github.arn]
#     }

#     # Allow only the plan workflow's PR/main subjects and the protected
#     # GitHub Actions environment used by the apply workflow.
#     condition {
#       test     = "StringEquals"
#       variable = "token.actions.githubusercontent.com:sub"
#       values = [
#         "repo:${var.github_repo}:pull_request",
#         "repo:${var.github_repo}:ref:refs/heads/main",
#         "repo:${var.github_repo}:environment:dev",
#       ]
#     }

#     condition {
#       test     = "StringEquals"
#       variable = "token.actions.githubusercontent.com:aud"
#       values   = ["sts.amazonaws.com"]
#     }
#   }
# }


locals {
  github_repo_parts = split("/", var.github_repo)
  github_oidc_repo  = "repo:${local.github_repo_parts[0]}@${var.github_owner_id}/${local.github_repo_parts[1]}@${var.github_repository_id}"
}

data "aws_iam_policy_document" "github_actions_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values = [
        "${local.github_oidc_repo}:pull_request",
        "${local.github_oidc_repo}:ref:refs/heads/main",
        "${local.github_oidc_repo}:environment:dev",
      ]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "github_actions" {
  name                 = "github-actions-terraform-role"
  assume_role_policy   = data.aws_iam_policy_document.github_actions_assume.json
  max_session_duration = 3600

  tags = {
    Project   = "aws-terraform-platform"
    ManagedBy = "terraform"
  }
}

# AdministratorAccess — GitHub Actions needs to provision the full
# platform (VPC, EKS, IAM roles, Helm releases, etc.).
# Scope this down once the platform is stable.
resource "aws_iam_role_policy_attachment" "github_actions_admin" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
