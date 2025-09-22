resource "google_compute_backend_service" "default" {
  name          = var.lb_name
  protocol      = "HTTP"
  port_name     = "http"
  timeout_sec   = 10
  health_checks = [var.health_check]

  backend {
    group = var.mig_self_link
  }

  depends_on = [var.health_check_depends_on]
}

resource "null_resource" "wait_for_health_check" {
  depends_on = [google_compute_backend_service.default]
}

resource "google_compute_url_map" "default" {
  name            = "${var.lb_name}-url-map"
  default_service = google_compute_backend_service.default.id
}

resource "google_compute_target_http_proxy" "default" {
  name    = "${var.lb_name}-http-proxy"
  url_map = google_compute_url_map.default.id
}

resource "google_compute_global_forwarding_rule" "default" {
  name       = "${var.lb_name}-fw-rule"
  target     = google_compute_target_http_proxy.default.id
  port_range = "80"
}
