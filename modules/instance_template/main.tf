resource "google_compute_instance_template" "template" {
  name         = var.instance_name
  machine_type = var.machine_type

  disk {
    auto_delete  = true
    boot         = true
    source_image = var.image
  }

  network_interface {
    network    = var.network
    subnetwork = var.subnetwork
    access_config {}
  }
  metadata_startup_script = file("${path.root}/nginx-startup.sh")

}
