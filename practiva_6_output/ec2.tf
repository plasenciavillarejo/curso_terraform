resource "aws_instance" "public_instance" {
  ami           = "ami-0f9fa7cd5a3697470"     # Amazon Linux 2023 (Free Tier)
  instance_type = "t3.micro"                  # Free Tier elegible
  subnet_id     = aws_subnet.public_subnet.id # Indicamos nuestra aws_subnet que tenemos dentro del fichero vpc.tf
  # Asociamos la instancia Security Groups
  vpc_security_group_ids = [aws_security_group.sg_public_instance.id]

  #lifecycle {
  /* Cuando queremos deployear una instancia que ha sufrido un cambio, le podemos indicar que primero la cree y posteriormente destruya la anterior
     1.- Ejecuta primero la instancia nueva
     2.- Borra la antigua instancia */
    #create_before_destroy = true

    # Con esto le indicamos que no destruya ningún recurso. Esto se utiliza en sitios críticos que bajo ningún concepto puede ser destruido.
    #prevent_destroy = true

    # Esto indica que ignora los campos, por ejemplo, "aws_instance" "public_instance". Con esto ignora los cambios y al hacer terraform plan, no detectará el cambio
    /*ignore_changes = [ 
      ami,
      subnet_id
     ]*/
    /* Una lista de recuros los cuales si sufren algun cambio van a disparar el replace de esta instancia. Mientras no toquemos nuestra private_subnet, este recurso va a
    parecer intacto
    
    replace_triggered_by = [ 
      # Esto indica toda la instancia
      # aws_subnet.private_subnet
      # Esto es si solo hay un cambio en el id
      aws_subnet.private_subnet.id
     ]*/
  #}
  
}