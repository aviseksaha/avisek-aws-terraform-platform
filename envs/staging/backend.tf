terraform {
  backend "s3" {
    bucket         = "aws-terraform-platform-tfstate-406260455716"
    key            = "staging/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}
