resource "google_artifact_registry_repository" "docker" {
  location      = var.region
  repository_id = "shortener"
  format        = "DOCKER"
  depends_on    = [google_project_service.apis]
}

locals {
  backend_tag = substr(sha256(join("", [
    filesha256("${path.module}/../app/backend/Dockerfile"),
    filesha256("${path.module}/../app/backend/main.py"),
    filesha256("${path.module}/../app/backend/requirements.txt"),
  ])), 0, 12)

  frontend_tag = substr(sha256(join("", [
    filesha256("${path.module}/../app/frontend/Dockerfile"),
    filesha256("${path.module}/../app/frontend/main.py"),
    filesha256("${path.module}/../app/frontend/requirements.txt"),
    filesha256("${path.module}/../app/frontend/static/index.html"),
  ])), 0, 12)

  backend_image  = "${var.region}-docker.pkg.dev/${var.project_id}/shortener/backend:${local.backend_tag}"
  frontend_image = "${var.region}-docker.pkg.dev/${var.project_id}/shortener/frontend:${local.frontend_tag}"
}

resource "terraform_data" "backend_image" {
  triggers_replace = local.backend_image

  depends_on = [
    google_artifact_registry_repository.docker,
    google_project_iam_member.cloudbuild_artifacts,
  ]

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]
    command     = "gcloud builds submit --project '${var.project_id}' --tag '${local.backend_image}' '${abspath("${path.module}/../app/backend")}'"
  }
}

resource "terraform_data" "frontend_image" {
  triggers_replace = local.frontend_image

  depends_on = [
    google_artifact_registry_repository.docker,
    google_project_iam_member.cloudbuild_artifacts,
  ]

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]
    command     = "gcloud builds submit --project '${var.project_id}' --tag '${local.frontend_image}' '${abspath("${path.module}/../app/frontend")}'"
  }
}
