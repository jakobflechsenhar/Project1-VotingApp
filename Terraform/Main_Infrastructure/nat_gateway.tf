#--------------------------------------------------------#
# NAT Gateway
#--------------------------------------------------------#

# NAT Gateway is places in public subnet and allows private subnet outbound internet access

resource "aws_eip" "nat_eip_jakob" {
  tags = { Name = "NAT-EIP-Jakob" }
}
resource "aws_nat_gateway" "nat_gw_jakob" {
  allocation_id = aws_eip.nat_eip_jakob.id
  subnet_id     = aws_subnet.public_subnet_jakob.id
  depends_on    = [aws_internet_gateway.igw_jakob] # ensure IGW exists
  tags          = { Name = "NatGatewayJakob" }
}
