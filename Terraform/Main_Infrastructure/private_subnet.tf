#--------------------------------------------------------#
# private_subnet.tf
#--------------------------------------------------------#

resource "aws_subnet" "private_subnet_jakob" {
  vpc_id                  = aws_vpc.my_vpc_jakob.id
  cidr_block              = var.private_subnet_cidr
  map_public_ip_on_launch = false # important: private subnet instances don't get public IPs
  availability_zone       = var.private_subnet_az
  tags                    = { Name = "PrivateSubnetJakob" }
}
