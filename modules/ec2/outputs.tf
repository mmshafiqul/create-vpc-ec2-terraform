output "public_instance_id" {
  value       = aws_instance.public.id
  description = "ID of the public EC2 instance"
}

output "public_instance_public_ip" {
  value       = aws_instance.public.public_ip
  description = "Public IP address of the public EC2 instance"
}

output "bastion_instance_id" {
  value       = aws_instance.bastion.id
  description = "ID of the bastion host"
}

output "bastion_instance_public_ip" {
  value       = aws_instance.bastion.public_ip
  description = "Public IP address of the bastion host"
}

output "private_instance_id" {
  value       = aws_instance.private.id
  description = "ID of the private EC2 instance"
}

output "private_instance_private_ip" {
  value       = aws_instance.private.private_ip
  description = "Private IP address of the private EC2 instance"
}

output "public_security_group_id" {
  value       = aws_security_group.public.id
  description = "ID of the public security group"
}

output "private_security_group_id" {
  value       = aws_security_group.private.id
  description = "ID of the private security group"
}