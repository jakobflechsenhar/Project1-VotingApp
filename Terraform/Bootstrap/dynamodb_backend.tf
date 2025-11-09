#--------------------------------------------------------#
# DynamoDB for the Backend Remote State File Lock
#--------------------------------------------------------#

resource "aws_dynamodb_table" "tfstate_lock_jakob" {
  name         = "terraform-state-lock-jakob"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"
  attribute {
    name = "LockID"
    type = "S" # string
  }
  tags = {
    Name = "TerraformStateLockJakob"
  }
}
