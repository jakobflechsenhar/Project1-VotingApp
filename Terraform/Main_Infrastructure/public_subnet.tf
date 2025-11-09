#--------------------------------------------------------#
# public_subnet.tf
#--------------------------------------------------------#

resource "aws_subnet" "public_subnet_jakob" {
  vpc_id                  = aws_vpc.my_vpc_jakob.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.public_subnet_az
  tags                    = { Name = "PublicSubnetJakob" }
}
