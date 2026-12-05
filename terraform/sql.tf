resource "google_sql_database_instance" "db" {
  name                = "shortener-pg"
  database_version    = "POSTGRES_15"
  region              = var.region
  deletion_protection = false

  settings {
    tier              = "db-f1-micro"
    edition           = "ENTERPRISE"
    availability_type = "ZONAL"
    disk_size         = 10
    disk_type         = "PD_HDD"
    disk_autoresize   = false

    backup_configuration {
      enabled = false
    }

    ip_configuration {
      ipv4_enabled = true
    }
  }

  depends_on = [google_project_service.apis]
}

resource "google_sql_database" "app" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name
}

resource "google_sql_user" "app" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name
  password = random_password.db.result

  # Postgres rechaza DROP ROLE si el rol es dueño de alguna tabla.
  # ABANDON hace que destroy no intente borrar el usuario: se va con la instancia.
  deletion_policy = "ABANDON"
}
