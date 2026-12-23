resource "google_compute_instance_template" "ig_template" {
  name_prefix  = "ig-template-${var.name}-"
  machine_type = var.machine_type
  tags = [
    "ig-instance",
    "training",
    "trainer-kul"
  ]
  network_interface {
    subnetwork = data.google_compute_subnetwork.central1.self_link
    access_config {}
  }
  metadata = {
    ssh-keys = local.ssh-keys
  }
  service_account {
    email = google_service_account.app_sa.email
    scopes = [
      "cloud-platform"
    ]
  }
  metadata_startup_script = templatefile(
    "${path.module}/startup.sh.tftpl",
    {
      app_py_b64               = filebase64("${path.module}/app.py")
      index_html_b64           = filebase64("${path.module}/templates/index.html")
      db_user                  = google_sql_user.db_user.name
      db_name                  = google_sql_database.demo.name
      db_secret_version        = "${google_secret_manager_secret.db_password.id}/versions/latest"
      instance_connection_name = google_sql_database_instance.postgres.connection_name
      cloud_sql_proxy_version  = "2.18.2"
    }
  )
  disk {
    source_image = "projects/ubuntu-os-cloud/global/images/family/ubuntu-2404-lts-amd64"
    auto_delete  = true
    boot         = true
    disk_size_gb = 10
  }
  # lifecycle {
  #   create_before_destroy = true
  # }
}