resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = var.network

  allow {
    protocol = "tcp"
    ports    = ["80", "22"]
  }

  # Allow LB health check ranges + optionally 0.0.0.0/0 for testing
  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22",
    "0.0.0.0/0" # remove in production, keep only HC ranges
  ]
}
