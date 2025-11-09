#--------------------------------------------------------#
# EC2 Instances
#--------------------------------------------------------#

# Web (frontend) instance in public subnet (Instance A)
resource "aws_instance" "web_server_instance_jakob" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_subnet_jakob.id
  vpc_security_group_ids = [aws_security_group.frontend_sg_jakob.id]
  key_name               = var.key_pair_name
  tags                   = { Name = "WebServerInstanceJakob" }
}

# Backend instance in private subnet (Instance B) - runs Redis + Worker
resource "aws_instance" "backend_instance_jakob" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet_jakob.id
  vpc_security_group_ids = [aws_security_group.backend_sg_jakob.id]
  key_name               = var.key_pair_name # needed if you plan to ssh via bastion
  tags                   = { Name = "BackendInstanceJakob" }
  # no associate_public_ip_address: private subnet => no public IP
}

# Database instance in private subnet (Instance C) - runs PostgreSQL
resource "aws_instance" "db_instance_jakob" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet_jakob.id
  vpc_security_group_ids = [aws_security_group.database_sg_jakob.id]
  key_name               = var.key_pair_name # optional, for bastion-accessed SSH
  tags                   = { Name = "DatabaseInstanceJakob" }
}

