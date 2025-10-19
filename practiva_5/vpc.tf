resource "aws_vpc" "vpc_practica_terraform_euwest" {
  cidr_block = var.euwest_cidr
  tags = {
    Name = "VPC_PRACTICA_TERRAFORM"
    env = "Dev"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.vpc_practica_terraform_euwest.id
  cidr_block = var.subnets[0]
  # Esto indicamos que pueda asignar direcciones públicas a alguna instancia
  map_public_ip_on_launch = true
  tags = {
    Name = "Public Subnet"
    env = "Dev"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.vpc_practica_terraform_euwest.id
  cidr_block = var.subnets[1]
    tags = {
    Name = "Private Subnet"
    env = "Dev"
  }
}
