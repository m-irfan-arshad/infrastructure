terraform {
  backend "gcs" {
    bucket = "medtel-terraform-prod-bucket"
    prefix = "terraform/state"
  }
}