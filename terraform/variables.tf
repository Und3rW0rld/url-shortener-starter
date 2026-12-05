variable "project_id" {
  description = "ID del proyecto de Google Cloud"
  type        = string
}

variable "region" {
  description = "Región de Cloud Run, Cloud SQL y Artifact Registry"
  type        = string
  default     = "us-central1"
}
