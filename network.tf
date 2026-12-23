resource "google_compute_network" "vpc_network" {
  name                    = "terraform-vpc-${var.name}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default_subnetwork" {
  name          = "terraform-subnet-${var.name}"
  ip_cidr_range = "10.10.10.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc_network.id
}
variable "network_id" {
  default = null
}
variable "required" {
  default = {
    network = true
    subnetwork = true
  }
}