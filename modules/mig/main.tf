resource "google_compute_region_instance_group_manager" "mig" {
  name               = var.mig_name
  region             = var.region
  base_instance_name = var.mig_name
  version {
    instance_template = var.instance_template
  }
  target_size = var.target_size

  auto_healing_policies {
    health_check      = var.health_check
    initial_delay_sec = 60
  }
}

resource "google_compute_region_autoscaler" "mig_autoscaler" {
  name   = "${var.mig_name}-autoscaler"
  region = var.region
  target = google_compute_region_instance_group_manager.mig.id

  autoscaling_policy {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas
    cpu_utilization {
      target = 0.6 # scale out if average CPU > 60%
    }
  }

  depends_on = [google_compute_region_instance_group_manager.mig]
}
