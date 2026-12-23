terraform {
  required_version = ">= 1.17"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 8.12"
    }
    tls = {
      source  = "hashicorp/tls"
      version = ">= 4.4"
    }
    local = {
      source  = "hashicorp/local"
      version = ">= 2.9"
    }
    random = {
      source  = "hashicorp/random"
      version = "> 3.9, < 4.0"
    }
  }
}

provider "google" {
  region = "us-central1"
}

variable "name" {
  description = "The name of the resource"
  type        = string
  default     = "sundar"
}