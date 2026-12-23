resource "google_compute_health_check" "ssh_health_check" {
  name                = "ssh-health-check-${var.name}"
  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3
  tcp_health_check {
    port = 22
  }
}
resource "google_compute_health_check" "http_health_check" {
  name                = "http-health-check-${var.name}"
  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3

  http_health_check {
    port         = 80
    request_path = "/healthz"
  }
}

resource "google_compute_firewall" "allow_ssh1" {
 for_each  = var.firewall
  name      = "ig-allow-${each.key}-${var.name}"
  network   = local.network
  direction = "INGRESS"
  source_ranges = var.firewall.source_range
  target_tags = var.firewall.target_tags
  allow {
    protocol = "tcp"
    ports = [
      each.value
    ]
  }
}

resource "google_compute_firewall" "allow_health_check1" {
  for_each  = var.firewall
  name      = "ig-allow-health-check-${each.key}-${var.name}"
  network   = local.network
  direction = "INGRESS"
  source_ranges = [
    "130.211.0.0/22",
    "35.191.0.0/16"
  ]
  target_tags = var.firewall.target_tags
  allow {
    protocol = "tcp"
    ports = [
      each.value
    ]
  }
}
 