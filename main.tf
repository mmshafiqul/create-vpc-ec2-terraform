# SSH Key Management Module - Generate and register SSH keys
module "key" {
    source = "./modules/key"
    key_name = var.key_name
    algorithm = var.algorithm
    rsa_bits = var.rsa_bits
}

# VPC Module - Create network infrastructure with public and private subnets
module "vpc" {
  source = "./modules/vpc"

  ipv4_cidr_block         = var.ipv4_cidr_block
  ipv6_cidr_block_enabled = var.ipv6_cidr_block_enabled
  enable_dns_support      = var.enable_dns_support
  enable_dns_hostnames    = var.enable_dns_hostnames
  public_subnet_cidr_blocks = var.public_subnet_cidr_blocks
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  tags                    = var.tags
}

# EC2 Module - Deploy instances with proper security and networking
module "ec2" {
  source = "./modules/ec2"
  
  instance_type        = var.instance_type
  ami_id              = var.ami_id
  vpc_id              = module.vpc.vpc_id
  public_subnet_ids   = module.vpc.public_subnet_ids
  private_subnet_ids  = module.vpc.private_subnet_ids
  key_name            = module.key.key_name
  tags                = var.tags
  
  depends_on = [
    module.key,
    module.vpc
  ]
}
