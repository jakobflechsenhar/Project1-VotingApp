#--------------------------------------------------------#
# remote_state_file.tf to coordinate the remote state file
#--------------------------------------------------------#

terraform {
  backend "s3" {
    bucket         = "jakob-tfstate-bucket-12345" # match your S3 bucket
    key            = "terraform.tfstate"          # path inside the bucket
    region         = "us-west-1"                  # Terraform reads the backend s3 block before anything else, so can't have variables here - only hard-coded
    dynamodb_table = "terraform-state-lock-jakob" # lock table
    encrypt        = true                         # encrypt state at rest
  }
}
