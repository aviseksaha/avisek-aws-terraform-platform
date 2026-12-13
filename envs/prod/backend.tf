terraform {
  backend "s3" {
    bucket         = "aws-terraform-platform-tfstate-023703348935"
    key            = "prod/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}
