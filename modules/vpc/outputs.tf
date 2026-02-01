output "vpc_id" {
    value = aws_vpc.vpc.id
}

output "vpc_cidr_block" {
    value = aws_vpc.vpc.cidr_block
}

output "vpc_ipv6_cidr_block" {
    value = aws_vpc.vpc.ipv6_cidr_block
}

output "vpc_tags" {
    value = aws_vpc.vpc.tags
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "IDs of the public subnets"
}

output "private_subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "IDs of the private subnets"
}

output "internet_gateway_id" {
  value       = aws_internet_gateway.gw.id
  description = "ID of the internet gateway"
}

output "public_route_table_id" {
  value       = aws_route_table.public.id
  description = "ID of the public route table"
}

output "private_route_table_id" {
  value       = aws_route_table.private.id
  description = "ID of the private route table"
}