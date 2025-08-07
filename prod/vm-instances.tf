############################################
########## Presidio Prod VM ################
############################################
resource "google_compute_address" "vm_static_ip" {
  name         = "medtel-prod-presidio-vm-static-ip"
  region       = var.region
  address_type = "EXTERNAL"
  project      = var.project_id
}
# Create VM instance in the public subnet with the reserved static IP
resource "google_compute_instance" "presidio_prod_vm" {
  name         = "presidio-medtel-prod-unattented"
  machine_type = "e2-standard-8"
  zone         = var.zone
  project      = var.project_id
  depends_on = [google_compute_address.vm_static_ip]

  # Boot disk configuration
  boot_disk {
    initialize_params {
      image = "windows-server-2025-dc-v20250710"
      size  = 75
      type  = "pd-standard"
    }
  }

  attached_disk {
    source      = google_compute_region_disk.presidio_prod_unattended_shared_disk.self_link
    mode        = "READ_WRITE"  # or "READ_ONLY"
  }

  # Network interface - connect to public subnet with static external IP
  network_interface {
    subnetwork = google_compute_subnetwork.public_subnet.id
    # Assign the reserved static external IP
    access_config {
      nat_ip = google_compute_address.vm_static_ip.address
    }
  }

  # Metadata for Windows configuration
  metadata = {
    enable-osconfig=true,
    enable-oslogin=true
  }

  # Apply firewall tags for RDP access
  tags = ["rdp-public"]

  # Labels for resource management
  labels = {
    name = "medtel-prod-presidio-vm"
    type = "presidio-instance"
    environment = "prod"
    managedby   = "terraform"
    project     = "medtel"
    repository  = "infrastructure"
  }

  # Allow stopping for update
  allow_stopping_for_update = true

  lifecycle {
    ignore_changes = [
      boot_disk[0].initialize_params[0].image,
      metadata
    ]
  }
}
###################################################
# Shared Disk for Presidio Prod Unattended VM #
###################################################
resource "google_compute_region_disk" "presidio_prod_unattended_shared_disk" {
  name          = "presidio-prod-shared-disk"
  project       = var.project_id
  type          = "pd-balanced"  # or pd-ssd, pd-balanced
  region        = var.region
  replica_zones = ["us-central1-a", "us-central1-b"]
  size          = 10  # Size in GB
  labels = {
    name = "presidio-prod-shared-disk"
    type = "shared-disk"
    environment = "prod"
    managedby   = "terraform"
    project     = "medtel"
    repository  = "infrastructure"
  }
}