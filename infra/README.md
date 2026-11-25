# infra · reservas-canchas

Terraform describe un contenedor Docker con la app. Todo corre en tu máquina.

```
infra/
├── modules/servicio/   ← el contenedor (se escribe una vez)
└── envs/
    ├── desarrollo/     ← puerto 8000
    └── pruebas/        ← puerto 8080
```

Cada carpeta de `envs/` tiene su propio estado. Las entradas se cambian en su `terraform.tfvars`.

## Flujo (desde `infra/envs/desarrollo`)
```bash
terraform init
```
```bash
terraform plan
```
```bash
terraform apply
```
```bash
terraform output
```
```bash
terraform destroy
```

## Probar un cambio
Edita **una** línea de `terraform.tfvars`, corre `terraform plan`, lee el símbolo y deja el valor original:
- `memoria_mb = 512` → `~` (cambia en el lugar)
- `imagen = "reservas-canchas:1.3.0"` → `-/+` (se reemplaza)
- `puerto = 8001` → `-/+` (se reemplaza)

## Notas
- La imagen es local: `docker build -t reservas-canchas:1.2.0 -t reservas-canchas:1.3.0 .` desde la raíz del repo.
- El estado (`terraform.tfstate`) no se sube a git. El `.terraform.lock.hcl` sí.
- El workflow `infra` valida formato y configuración en cada push.
