variable "nombre" {
  description = "Nombre base del servicio."
  type        = string
}

variable "entorno" {
  description = "desarrollo o pruebas."
  type        = string
}

variable "imagen" {
  description = "Imagen con versión concreta."
  type        = string
}

variable "puerto" {
  description = "Puerto del anfitrión."
  type        = number
}

variable "memoria_mb" {
  description = "Límite de memoria, en MB."
  type        = number
}
