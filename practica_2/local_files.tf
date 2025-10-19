# Para agregar un provider y utilzarlo en otro sitio bastará con hacerlo: ${nombre_recurso.nombre.objeto} -> ${random_string.sufijo.id}
# Esto nos generara un fichero txt con el nombre productos-aabb.txt
# Si necesitamos generar más de un recurso podemos hacerlo mediante la clausula count
resource "local_file" "productos" {
  count = 5
  content = "Lita de productos para el mes siguiente"
  filename = "productos-${random_string.sufijo[count.index].id}.txt"
}
