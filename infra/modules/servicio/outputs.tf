output "resumen" {
  description = "Qué se describió, para leer sin abrir el estado."
  value       = "${var.nombre} (${var.entorno}) → ${var.imagen}, puerto ${var.puerto}, ${var.memoria_mb} MB"
}

output "url" {
  description = "Dónde responde el servicio."
  value       = "http://localhost:${var.puerto}"
}
