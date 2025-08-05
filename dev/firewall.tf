resource "google_compute_firewall" "allow_rdp" {
  name    = "medtel-dev-allow-rdp-from-internet"
  network = google_compute_network.vpc.name
  project = var.project_id

  allow {
    protocol = "tcp"
    ports    = ["3389"]
  }

  source_ranges = [
    "0.0.0.0/0"
  ]

  target_tags = ["rdp-public"]
}

resource "google_compute_firewall" "allow_http" {
  name    = "medtel-dev-allow-http-from-internet"
  network = google_compute_network.vpc.name
  project = var.project_id

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = [
    "0.0.0.0/0"
  ]

  target_tags = ["http-public"]
}