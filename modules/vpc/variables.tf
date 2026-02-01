variable "ipv4_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "ipv6_cidr_block" {
  type    = string
  default = null
}

variable "ipv6_cidr_block_enabled" {
  type    = bool
  default = false
}

variable "enable_dns_support" {
  type    = bool
  default = true
}

variable "enable_dns_hostnames" {
  type    = bool
  default = true
}

variable "public_subnet_cidr_blocks" {
  type        = list(string)
  description = "CIDR blocks for public subnets"
  default     = ["10.0.1.0/24"]
}

variable "private_subnet_cidr_blocks" {
  type        = list(string)
  description = "CIDR blocks for private subnets"
  default     = ["10.0.2.0/24"]
}

variable "tags" {
  type = map(string)
  default = {
    Name = "mmsuzon-vpc"
  }
}
