resource "google_storage_bucket" "example-bucket" {
  name          = "medtel-example-terraform-bucket"
  location      = "US"
  force_destroy = false
  uniform_bucket_level_access = true
}