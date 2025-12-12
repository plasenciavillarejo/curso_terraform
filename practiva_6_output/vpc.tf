resource "aws_vpc" "vpc_practica_terraform_euwest" {
  cidr_block = var.euwest_cidr
  tags = {
    Name = "VPC_PRACTICA_TERRAFORM"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id     = aws_vpc.vpc_practica_terraform_euwest.id
  cidr_block = var.subnets[0]
  # Esto indicamos que pueda asignar direcciones públicas a alguna instancia
  map_public_ip_on_launch = true
  tags = {
    Name = "Public Subnet"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id     = aws_vpc.vpc_practica_terraform_euwest.id
  cidr_block = var.subnets[1]
  tags = {
    Name = "Private Subnet"
  }
}
# Para poder acceder desde internet a nuestra VPC tenemos que indicar el siguiente recurso

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc_practica_terraform_euwest.id

  tags = {
    Name = "IGW VPC EU-WEST"
  }
}

## INIT -- Conectividad con internet se requiere de los siguientes recursos ###
# Recursos para que puedan salir a internet con su tabla de enrutamiento
resource "aws_route_table" "public_crt" {
  vpc_id = aws_vpc.vpc_practica_terraform_euwest.id

  route {
    cidr_block = "0.0.0.0/0"
    # Esto se asocia con el recurso aws_internet_gateway.gw.id
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "public crt"
  }
}

# Asociación de subnet con la tabla de enrutamiento
resource "aws_route_table_association" "crta_public_subnet" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_crt.id
}
## FIN -- Conectividad con internet se requiere de los siguientes recursos ###


## INI - Reglas de seguridad para verificar quien puede o no conectarse ##
resource "aws_security_group" "sg_public_instance" {
  name        = "Public Instance SG"
  description = "Allow SSH inbound traffic and ALL egress traffic"
  vpc_id      = aws_vpc.vpc_practica_terraform_euwest.id

  tags = {
    Name = "allow_tls"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.sg_public_instance.id
  cidr_ipv4         = var.sg_ingress_cidr
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.sg_public_instance.id
  cidr_ipv4         = var.sg_ingress_cidr
  ip_protocol       = "-1" # semantically equivalent to all ports
}
## FIN - Reglas de seguridad para verificar quien puede o no conectarse ##
