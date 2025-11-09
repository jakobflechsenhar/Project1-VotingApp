#--------------------------------------------------------#
# outputs_root.tf
#--------------------------------------------------------#

/*
Unless specified in Terraform files, many resource attributes such as EC2 IPs 
are automatically assigned by AWS. The output files tell Terraform which values 
from your resources to display after apply (after they're created in e.g. AWS). 
You can view them with terraform output, and use them in scripts or other modules.
*/

output "vpc_id_jakob" {
  description = "VPC ID created in Jakob's environment"
  value       = aws_vpc.my_vpc_jakob.id
}

output "ec2_public_ip_jakob" {
  description = "Public IP of the EC2 instance (web server)"
  value       = aws_instance.web_server_instance_jakob.public_ip
}

output "ec2_public_dns_jakob" {
  description = "Public DNS (if any) of the EC2 web server"
  value       = aws_instance.web_server_instance_jakob.public_dns
}

output "backend_private_ip" {
  description = "Private IP of backend (Redis + worker) instance"
  value       = aws_instance.backend_instance_jakob.private_ip
}

output "db_private_ip" {
  description = "Private IP of database instance"
  value       = aws_instance.db_instance_jakob.private_ip
}
