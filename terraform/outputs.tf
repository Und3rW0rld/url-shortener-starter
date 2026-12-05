output "frontend_url" {
  description = "URL pública del frontend. Va en ENTREGA.yaml"
  value       = google_cloud_run_v2_service.frontend.uri
}

output "backend_url" {
  description = "URL del backend. Sin X-Shared-Secret responde 401"
  value       = google_cloud_run_v2_service.backend.uri
}
