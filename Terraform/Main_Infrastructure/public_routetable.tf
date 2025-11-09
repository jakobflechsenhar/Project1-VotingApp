#--------------------------------------------------------#
# public_routetable.tf
#--------------------------------------------------------#

resource "aws_route_table" "public_rt_jakob" {
  vpc_id = aws_vpc.my_vpc_jakob.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_jakob.id
  } # For all destinations (0.0.0.0/0 = the Internet), send traffic from this subnet to the Internet Gateway
  tags = { Name = "PublicRouteTableJakob" }
}
resource "aws_route_table_association" "public_rt_assoc_jakob" {
  subnet_id      = aws_subnet.public_subnet_jakob.id
  route_table_id = aws_route_table.public_rt_jakob.id
} # associate this table with the public subnet
