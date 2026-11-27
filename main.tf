
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_vpc" "terraform_lab" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "terraform-lab-vpc"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.terraform_lab.id
  cidr_block              = "10.20.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name        = "terraform-lab-public-subnet"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}

resource "aws_internet_gateway" "terraform_lab" {
  vpc_id = aws_vpc.terraform_lab.id

  tags = {
    Name        = "terraform-lab-igw"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.terraform_lab.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform_lab.id
  }

  tags = {
    Name        = "terraform-lab-public-rt"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "terraform_lab" {
  name        = "terraform-lab-sg"
  description = "Security group for Terraform EC2 lab"
  vpc_id      = aws_vpc.terraform_lab.id

  tags = {
    Name        = "terraform-lab-sg"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}

resource "aws_vpc_security_group_egress_rule" "allow_outbound" {
  security_group_id = aws_security_group.terraform_lab.id

  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"

  description = "Allow outbound IPv4 traffic"
}


resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.terraform_lab.id

  cidr_ipv4   = var.ssh_cidr
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  description = "Allow SSH from my public IP"
}


# It will find the latest ubuntu 24.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

#Create the EC2 instance
resource "aws_instance" "terraform_lab" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.terraform_lab.id]
  associate_public_ip_address = true
  key_name                    = "EC2-1-Pairkey"

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name        = "terraform-lab-ec2"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}