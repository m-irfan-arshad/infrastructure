terraform {
  backend "gcs" {
    bucket = "medtel-terraform-dev-bucket"
    prefix = "terraform/state"
  }
}