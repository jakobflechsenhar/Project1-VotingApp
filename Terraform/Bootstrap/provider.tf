#--------------------------------------------------------#
# Provider.tf of the Bootstrap
#--------------------------------------------------------#

terraform {
  required_version = ">= 1.8.0"
}
provider "aws" {
  region = "us-west-1"
}