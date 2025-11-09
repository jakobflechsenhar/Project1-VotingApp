#--------------------------------------------------------#
# internet_gateway.tf
#--------------------------------------------------------#

resource "aws_internet_gateway" "igw_jakob" {
  vpc_id = aws_vpc.my_vpc_jakob.id
  tags   = { Name = "InternetGatewayJakob" }
}
