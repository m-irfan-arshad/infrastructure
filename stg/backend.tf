terraform {
  backend "gcs" {
    bucket = "medtel-terraform-stg-bucket"
    prefix = "terraform/state"
  }
}