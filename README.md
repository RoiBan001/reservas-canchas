# reservas-canchas · Encuentro 5: infraestructura declarativa

Terraform describe el servicio; Docker lo ejecuta en tu máquina.

## Antes de la clase
1. Docker Desktop abierto: `docker version`
2. Terraform instalado: `terraform version`
3. Construir la imagen (desde la raíz del repo):

```bash
docker build -t reservas-canchas:1.2.0 -t reservas-canchas:1.3.0 .
```

## Desplegar en local
```bash
cd infra/envs/desarrollo
```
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
curl localhost:8000/salud
```
```bash
terraform destroy
```

Más detalle en `infra/README.md`.
