# Configure an S3 backend after creating the state bucket.
#
# terraform {
#   backend "s3" {
#     bucket       = "YOUR-UNIQUE-TERRAFORM-STATE-BUCKET"
#     key          = "aws-eks/dev/terraform.tfstate"
#     region       = "ap-south-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
