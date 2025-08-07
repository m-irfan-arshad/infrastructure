terraform {
  backend "gcs" {
    bucket = "medtel-terraform-qa-bucket"
    prefix = "terraform/state"
  }
}