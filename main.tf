terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.8.0"
    }
  }
}

provider "google" {
  project = "test-project"
  region  = "us-central1"
}

resource "google_compute_backend_service" "cloudloadbalancing004f1" {
  name                  = "cloudloadbalancing004f1-backend"
  protocol              = "HTTP"
  port_name             = "http"
  timeout_sec           = 10
  health_checks         = [google_compute_health_check.cloudloadbalancing004f1_health_check.id]
  load_balancing_scheme = "EXTERNAL"

  backend {
    group           = google_compute_instance_group.cloudloadbalancing004f1_instance_group.id
    balancing_mode  = "UTILIZATION"
    capacity_scaler = 1.0
  }
}

resource "google_compute_health_check" "cloudloadbalancing004f1_health_check" {
  name = "cloudloadbalancing004f1-health-check"

  http_health_check {
    port = 80
  }
}

resource "google_compute_instance_group" "cloudloadbalancing004f1_instance_group" {
  name = "cloudloadbalancing004f1-instance-group"
  zone = "us-central1-a"
}
