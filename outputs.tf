output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID of the VPC"
}

output "vpc_cidr_block" {
  value       = module.vpc.vpc_cidr_block
  description = "CIDR block of the VPC"
}

output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "IDs of the public subnets"
}

output "private_subnet_ids" {
  value       = module.vpc.private_subnet_ids
  description = "IDs of the private subnets"
}

output "internet_gateway_id" {
  value       = module.vpc.internet_gateway_id
  description = "ID of the internet gateway"
}

output "key_name" {
  value       = module.key.key_name
  description = "Name of the SSH key pair"
}

output "private_key_path" {
  value       = module.key.private_key_path
  description = "Local path to the generated SSH private key"
}

output "public_ec2_public_ip" {
  value       = module.ec2.public_instance_public_ip
  description = "Public IP address of the public EC2 instance"
}

output "private_ec2_private_ip" {
  value       = module.ec2.private_instance_private_ip
  description = "Private IP address of the private EC2 instance"
}

output "bastion_host_public_ip" {
  value       = module.ec2.bastion_instance_public_ip
  description = "Public IP address of the bastion host"
}

output "public_security_group_id" {
  value       = module.ec2.public_security_group_id
  description = "ID of the public security group"
}

output "private_security_group_id" {
  value       = module.ec2.private_security_group_id
  description = "ID of the private security group"
}