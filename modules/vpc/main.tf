# create vpc
resource "aws_vpc" "vpc" {
    cidr_block = var.ipv4_cidr_block
    enable_dns_support = var.enable_dns_support
    enable_dns_hostnames = var.enable_dns_hostnames
    tags = var.tags
}

# Create public subnet
resource "aws_subnet" "public" {
  count             = length(var.public_subnet_cidr_blocks)
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.public_subnet_cidr_blocks[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
  
  map_public_ip_on_launch = true
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-public-${count.index + 1}"
    Type = "Public"
  })
  
  depends_on = [aws_vpc.vpc]
}

# Create private subnet
resource "aws_subnet" "private" {
  count             = length(var.private_subnet_cidr_blocks)
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_subnet_cidr_blocks[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
  
  map_public_ip_on_launch = false
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-private-${count.index + 1}"
    Type = "Private"
  })
  
  depends_on = [aws_vpc.vpc]
}

# Create Internet Gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-igw"
  })
  
  depends_on = [aws_vpc.vpc]
}

# Create public route table with internet access
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.vpc.id
  
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-public-rt"
  })
  
  depends_on = [aws_internet_gateway.gw]
}

# Create private route table without internet access
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.vpc.id
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-private-rt"
  })
  
  depends_on = [aws_vpc.vpc]
}

# Associate public subnet with public route table
resource "aws_route_table_association" "public" {
  count          = length(aws_subnet.public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
  
  depends_on = [
    aws_subnet.public,
    aws_route_table.public
  ]
}

# Associate private subnet with private route table
resource "aws_route_table_association" "private" {
  count          = length(aws_subnet.private)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
  
  depends_on = [
    aws_subnet.private,
    aws_route_table.private
  ]
}

# Get available availability zones
data "aws_availability_zones" "available" {
  state = "available"
}