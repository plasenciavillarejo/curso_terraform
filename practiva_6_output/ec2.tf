resource "aws_instance" "public_instance" {
  ami           = "ami-0f9fa7cd5a3697470"   # Amazon Linux 2023 (Free Tier)
  instance_type = "t3.micro"                # Free Tier elegible
  subnet_id              = aws_subnet.public_subnet.id # Indicamos nuestra aws_subnet que tenemos dentro del fichero vpc.tf
}