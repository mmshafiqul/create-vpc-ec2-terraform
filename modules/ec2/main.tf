# Create public security group for internet-facing resources
resource "aws_security_group" "public" {
  name_prefix = "${var.tags.Name}-public-sg-"
  vpc_id      = var.vpc_id
  
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-public-sg"
  })
  
  lifecycle {
    create_before_destroy = true
  }
}

# Create private security group for internal resources
resource "aws_security_group" "private" {
  name_prefix = "${var.tags.Name}-private-sg-"
  vpc_id      = var.vpc_id
  
  ingress {
    description     = "SSH from public security group"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public.id]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-private-sg"
  })
  
  lifecycle {
    create_before_destroy = true
  }
}

# Create public EC2 instance for internet-facing applications
resource "aws_instance" "public" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.public.id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-public"
  })
  
  depends_on = [aws_security_group.public]
}

# Create bastion host for secure access to private resources
resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.public.id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-bastion"
  })
  
  depends_on = [aws_security_group.public]
}

# Create private EC2 instance for internal resources
resource "aws_instance" "private" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.private_subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.private.id]
  key_name                    = var.key_name
  associate_public_ip_address = false
  
  tags = merge(var.tags, {
    Name = "${var.tags.Name}-private"
  })
  
  depends_on = [aws_security_group.private]
}