#--------------------------------------------------------#
# Fetching the Ubuntu AMI info from AWS
#--------------------------------------------------------#
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical is the company that makes Ubuntu and this is their official AWS account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}