resource "local_file" "mensaje" {
  content = "Lita de productos para el mes siguiente"
  filename = "productos.txt"
}