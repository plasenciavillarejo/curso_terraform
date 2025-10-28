# Para configurar los PROVIDERS solo nos bastaría con agregar las siguientes líneas.check "name" 

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.15.0"
    }
  }
}

# Aquí solo indicamos la región con la que vamos a trabajar
provider "aws" {
    region = "eu-west-1"
    # Los tags que indiquemos aquí, se van a aplicar por defecto a todos los recuros que nosotros desplegemos
    default_tags {
      tags = var.tags
    }
}