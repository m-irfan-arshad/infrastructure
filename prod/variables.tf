# GCP Project Configuration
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

# Environment Configuration
variable "environment" {
  description = "The environment (dev, qa, staging, production)"
  type        = string
  default     = "prod"
}

# Common Tags
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "prod"
    ManagedBy   = "terraform"
    Project     = "medtel"
    Repository  = "infrastructure"
  }
}

### VPC Variables ###
variable "network_name" {
  description = "The name of the network"
  type        = string
}

variable "project_id" {
  description = "The ID of the project"
  type        = string
}

variable "public_subnet_name" {
  description = "The name of the public subnet"
  type        = string
}

variable "public_subnet_ip" {
  description = "The IP range for the public subnet"
  type        = string
}

variable "public_subnet_region" {
  description = "The region for the public subnet"
  type        = string
}

variable "private_subnet_name" {
  description = "The name of the private subnet"
  type        = string
}

variable "private_subnet_ip" {
  description = "The IP range for the private subnet"
  type        = string
} 

variable "private_subnet_region" {
  description = "The region for the private subnet"
  type        = string
}