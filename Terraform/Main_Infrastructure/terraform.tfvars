#--------------------------------------------------------#
# terraform.tfvars
#--------------------------------------------------------#

# Concrete values for the variables created in the Variables.tf file

aws_region         = "us-west-1"
key_pair_name      = "JakobKeyCali"
vpc_cidr           = "10.0.0.0/16"
public_subnet_cidr = "10.0.1.0/24"
public_subnet_az   = "us-west-1a"
instance_type      = "t3.micro"
