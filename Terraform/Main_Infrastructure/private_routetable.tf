#--------------------------------------------------------#
# private_routetable.tf
#--------------------------------------------------------#

resource "aws_route_table" "private_rt_jakob" {
  vpc_id = aws_vpc.my_vpc_jakob.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_jakob.id
  } # the private subnet should not talk directly to the IGW and instead send all default traffic to the NAT Gateway that lives in the public subnet
  tags = { Name = "PrivateRouteTableJakob" }
}
resource "aws_route_table_association" "private_rt_assoc_jakob" {
  subnet_id      = aws_subnet.private_subnet_jakob.id
  route_table_id = aws_route_table.private_rt_jakob.id
} # associate this table with the private subnet
