data "google_compute_network" "vpc_network" {
  name = "terraform-vpc-sundar"
}


data "google_compute_zones" "available" {
  region = "us-central1"
  status = "UP"
}
data "google_project" "current" {}