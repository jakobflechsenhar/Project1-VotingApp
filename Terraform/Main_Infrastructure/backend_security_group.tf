#--------------------------------------------------------#
# Backend Security Group
#--------------------------------------------------------#

resource "aws_security_group" "backend_sg_jakob" {
  name        = "BackendSGJakob"
  description = "Allow Redis and SSH only from Frontend SG"
  vpc_id      = aws_vpc.my_vpc_jakob.id
  # Allow Redis (6379) only from Frontend SG
  ingress {
    description     = "Allow Redis from Frontend SG"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.frontend_sg_jakob.id]
  }
  # Allow SSH only from Frontend SG
  ingress {
    description     = "Allow SSH from Frontend SG"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.frontend_sg_jakob.id]
  }
  # Outbound open
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "BackendSGJakob" }
}
