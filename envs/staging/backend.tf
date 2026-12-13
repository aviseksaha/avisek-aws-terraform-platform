terraform {
  backend "s3" {
    bucket         = "aws-terraform-platform-tfstate-023703348935"
    key            = "staging/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}
