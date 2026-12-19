provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "AWS-Terraform-EKS"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

data "aws_caller_identity" "current" {}

data "aws_availability_zones" "available" {
  state = "available"
}
