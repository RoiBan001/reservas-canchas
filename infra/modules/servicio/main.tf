# Un contenedor local gestionado por Terraform. No toca ninguna nube.
# Qué cambia en el sitio y qué reemplaza lo decide el proveedor, no tú:
#   memory                -> modificación en el sitio (~)
#   image, ports.external -> reemplazo (-/+)
resource "docker_container" "contenedor" {
  name   = "${var.nombre}-${var.entorno}"
  image  = var.imagen
  memory = var.memoria_mb

  ports {
    internal = 8000 # el puerto en el que escucha la aplicación dentro del contenedor
    external = var.puerto
  }
}
