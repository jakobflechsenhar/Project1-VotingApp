#--------------------------------------------------------#
# Database Security Group
#--------------------------------------------------------#

resource "aws_security_group" "database_sg_jakob" {
  name        = "DatabaseSGJakob"
  description = "Allow Postgres only from Backend SG"
  vpc_id      = aws_vpc.my_vpc_jakob.id
  # Allow Postgres (5432) only from Backend SG
  ingress {
    description     = "Allow Postgres from Backend SG"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.backend_sg_jakob.id]
  }
  # Allow SSH from Bastion
ingress {
  description     = "Allow SSH from Bastion"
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
  tags = { Name = "DatabaseSGJakob" }
}
