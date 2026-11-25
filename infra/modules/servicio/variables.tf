variable "nombre" {
  description = "Nombre base del servicio."
  type        = string
}

variable "entorno" {
  description = "Entorno que describe esta configuración."
  type        = string

  validation {
    condition     = contains(["desarrollo", "pruebas"], var.entorno)
    error_message = "El entorno debe ser desarrollo o pruebas."
  }
}

variable "imagen" {
  description = "Imagen con versión concreta (no 'latest'). Debe existir localmente: docker build."
  type        = string

  validation {
    condition     = !endswith(var.imagen, ":latest")
    error_message = "Usa una versión concreta de la imagen, no latest."
  }
}

variable "puerto" {
  description = "Puerto del anfitrión en el que se expone el servicio."
  type        = number

  validation {
    condition     = var.puerto >= 1024 && var.puerto <= 65535
    error_message = "El puerto debe estar entre 1024 y 65535."
  }
}

variable "memoria_mb" {
  description = "Límite de memoria del contenedor, en MB."
  type        = number

  validation {
    condition     = var.memoria_mb >= 64
    error_message = "La memoria mínima es 64 MB."
  }
}
