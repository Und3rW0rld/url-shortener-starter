locals {
  evaluator = "user:vdrestrepot@unal.edu.co"
}

resource "google_project_iam_member" "evaluator_viewer" {
  project = var.project_id
  role    = "roles/viewer"
  member  = local.evaluator
}

resource "google_project_iam_member" "evaluator_deleter" {
  project = var.project_id
  role    = "roles/resourcemanager.projectDeleter"
  member  = local.evaluator
}

resource "google_service_account" "backend" {
  account_id   = "shortener-backend"
  display_name = "Cloud Run backend"
  depends_on   = [google_project_service.apis]
}

resource "google_service_account" "frontend" {
  account_id   = "shortener-frontend"
  display_name = "Cloud Run frontend"
  depends_on   = [google_project_service.apis]
}

resource "google_project_iam_member" "backend_sql" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.backend.email}"
}

# Cloud Build empuja las imágenes al Artifact Registry.
resource "google_project_iam_member" "cloudbuild_artifacts" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${data.google_project.current.number}@cloudbuild.gserviceaccount.com"

  depends_on = [google_project_service.apis]
}
