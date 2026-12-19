variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "us-east-1"
}

variable "account_id" {
  description = "12-digit AWS account ID used in the globally unique state bucket name"
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id must be a 12-digit AWS account ID."
  }
}

variable "github_repo" {
  description = "GitHub repository in owner/name format for the OIDC trust policy"
  type        = string
  default     = "aviseksaha/avisek-aws-terraform-platform"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repo))
    error_message = "github_repo must be in owner/name format."
  }
}

variable "github_owner_id" {
  description = "GitHub owner ID used in the OIDC subject"
  type        = string
}

variable "github_repository_id" {
  description = "GitHub repository ID used in the OIDC subject"
  type        = string
}
