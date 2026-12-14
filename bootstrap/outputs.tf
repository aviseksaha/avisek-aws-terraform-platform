output "tfstate_bucket_name" {
  description = "S3 bucket name for Terraform remote state"
  value       = aws_s3_bucket.tfstate.bucket
}

output "github_actions_role_arn" {
  description = "IAM role ARN for GitHub Actions OIDC — paste into workflow ROLE_ARN"
  value       = aws_iam_role.github_actions.arn
}
