# Create VPC network
resource "google_compute_network" "vpc" {
  name                    = var.network_name
  auto_create_subnetworks = false
  routing_mode = "REGIONAL"
  project = var.project_id
}

# Create subnet with private Google access enabled
resource "google_compute_subnetwork" "private_subnet" {
  name          = var.private_subnet_name
  ip_cidr_range = var.private_subnet_ip
  region        = var.region
  network       = google_compute_network.vpc.id
  project = var.project_id
  
  # Enable private Google access
  private_ip_google_access = true
}

resource "google_compute_subnetwork" "public_subnet" {
  name          = var.public_subnet_name
  ip_cidr_range = var.public_subnet_ip
  region        = var.region
  network       = google_compute_network.vpc.id
  project = var.project_id
}

# Reserve a static external IP address
resource "google_compute_address" "nat_static_ip" {
  name         = "medtel-prod-nat-gateway-ip"
  region       = var.region
  address_type = "EXTERNAL"
  project = var.project_id
}
# Create Cloud Router (required for Cloud NAT)
resource "google_compute_router" "nat_router" {
  name    = "medtel-prod-nat-router"
  region  = var.region
  network = google_compute_network.vpc.id
  project = var.project_id
}
# Create Cloud NAT Gateway
resource "google_compute_router_nat" "nat_gateway" {
  name   = "medtel-prod-nat-gateway"
  router = google_compute_router.nat_router.name
  region = var.region
  project = var.project_id

  # Use the static IP we created
  nat_ip_allocate_option = "MANUAL_ONLY"
  nat_ips                = [google_compute_address.nat_static_ip.self_link]

  # Configure which subnets use this NAT
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  
  subnetwork {
    name                    = google_compute_subnetwork.private_subnet.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  # Optional: Configure logging
  log_config {
    enable = true
    filter = "ERRORS_ONLY"  # Options: ERRORS_ONLY, TRANSLATIONS_ONLY, ALL
  }
}