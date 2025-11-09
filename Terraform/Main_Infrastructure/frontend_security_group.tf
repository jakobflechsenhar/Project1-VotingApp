#--------------------------------------------------------#
# Frontend Security Group
#--------------------------------------------------------#

resource "aws_security_group" "frontend_sg_jakob" {
  name        = "FrontendSGJakob"
  description = "Allow HTTP and SSH from the Internet"
  vpc_id      = aws_vpc.my_vpc_jakob.id
  # Allow HTTP (port 80) from anywhere
  ingress {
    description = "Allow HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Allow Vote App HTTP (port 5000) from anywhere
  ingress {
    description = "Allow Vote App"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Allow Result App HTTP (port 4000) from anywhere
  ingress {
    description = "Allow Result App"
    from_port   = 4000
    to_port     = 4000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Allow SSH (port 22) from anywhere
  ingress {
    description = "Allow SSH from Internet"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Allow all outbound (default)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "FrontendSGJakob" }
}
