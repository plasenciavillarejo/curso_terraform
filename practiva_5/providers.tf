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
}