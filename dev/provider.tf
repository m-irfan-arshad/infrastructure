terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "6.44.0"
    }
  }
}

provider "google" {
  # Configuration options
  region = var.region
  zone = var.zone
}