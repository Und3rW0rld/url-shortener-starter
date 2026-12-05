terraform {
  required_version = ">= 1.9.0"

  # El bucket se crea a mano (Terraform no puede crear el bucket de su propio state).
  # terraform init -backend-config="bucket=NOMBRE_DEL_BUCKET"
  backend "gcs" {
    prefix = "shortener"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
