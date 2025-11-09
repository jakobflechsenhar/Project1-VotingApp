#--------------------------------------------------------#
# provider.tf
#--------------------------------------------------------#

# defines AWS provider and region

terraform {
  required_version = ">= 1.8.0"
}
provider "aws" {
  region = var.aws_region
}