variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where instances will be launched"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "List of public subnet IDs for instances"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs for instances"
}

variable "key_name" {
  type        = string
  description = "SSH key pair name for instances"
}

variable "tags" {
  type        = map(string)
  description = "Tags for EC2 instances"
  default = {
    Name = "mmsuzon-ec2"
    Environment = "production"
  }
}