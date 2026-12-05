# Terraform

Infraestructura del acortador en Google Cloud. Todo lo desplegable está en esta carpeta.

## A mano, una sola vez

1. Crear el proyecto de GCP y vincular la facturación.
2. Crear el bucket del state (nombre globalmente único, sin acceso público):

```text
gcloud storage buckets create gs://TU_PROYECTO-tfstate --project=TU_PROYECTO --location=us-central1 --uniform-bucket-level-access
```

3. Autenticar Terraform: `gcloud auth application-default login`

## Aplicar

```text
copy terraform.tfvars.example terraform.tfvars
```

Edita `project_id`. Luego:

```text
terraform init -backend-config="bucket=TU_PROYECTO-tfstate"
terraform apply
```

`terraform.tfvars` no se commitea. Cloud SQL tarda varios minutos. El primer apply puede fallar con 403 justo después de habilitar un API: espera un minuto y vuelve a aplicar.

La URL del frontend queda en el output `frontend_url`. Cópiala a `ENTREGA.yaml` en la raíz.

Para apagar el costo: `terraform destroy`.
