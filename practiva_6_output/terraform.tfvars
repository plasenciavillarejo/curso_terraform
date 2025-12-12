# AL llamar al archivo terraform.tfvars, las variables se carga de forma automática cuando hacemos "terraform plan"
euwest_cidr = "10.10.0.0/16"
#public_subnet = "10.10.0.0/24"
#private_subnet = "10.10.1.0/24"
subnets = ["10.10.0.0/24", "10.10.1.0/24"]

tags = {
  "env"         = "dev"
  "owner"       = "José Plasencia"
  "cloud"       = "AWS"
  "IAC"         = "Terraform"
  "IAC_Version" = "v1.13.4"
}

sg_ingress_cidr = "0.0.0.0/0"
