# GCP Project Configuration
variable "project_id" {
  description = "The ID of the Google Cloud project"
  type        = string
  default     = "your-project-id"  # Replace with your actual project ID
}

variable "region" {
  description = "The default region for Google Cloud resources"
  type        = string
  default     = "us-central1"  # Change to your preferred region
}

variable "zone" {
  description = "The default zone for Google Cloud resources"
  type        = string
  default     = "us-central1-a"  # Change to your preferred zone
}

# Authentication Configuration
variable "gcp_credentials_file" {
  description = "Path to the Google Cloud service account key file"
  type        = string
  default     = ""  # Leave empty if using Application Default Credentials
  sensitive   = true
}

# Environment Configuration
variable "environment" {
  description = "The environment (dev, qa, staging, production)"
  type        = string
  default     = "dev"
}

# Common Tags
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "dev"
    ManagedBy   = "terraform"
    Project     = "medtel"
  }
}
