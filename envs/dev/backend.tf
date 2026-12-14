terraform {
  backend "s3" {
    bucket         = "aws-terraform-platform-tfstate-023703348935"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile   = true
  }
}
