#--------------------------------------------------------#
# S3 Bucket for the Backend Remote State File
#--------------------------------------------------------#

resource "aws_s3_bucket" "tfstate_bucket_jakob" {
  bucket = "jakob-tfstate-bucket-12345" # must be globally unique!
  acl    = "private"
  versioning {
    enabled = true # keeps history of state files
  }
  tags = {
    Name = "TerraformStateBucket"
  }
}
