terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.47.0"
    }
  }
}

provider "google" {
  project = "my-project-id"
  region  = "us-central1"
}

resource "google_storage_bucket" "cloudstorage002F1_log_bucket" {
  name     = "cloudstorage002f1-log-bucket"
  location = "US"
}

resource "google_storage_bucket" "cloudstorage002F1" {
  name     = "cloudstorage002f1-bucket"
  location = "US"

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }

  lifecycle_rule {
    condition {
      age = 365
    }
    action {
      type = "Delete"
    }
  }

  lifecycle_rule {
    condition {
      age                   = 30
      matches_storage_class = ["STANDARD"]
    }
    action {
      type          = "SetStorageClass"
      storage_class = "NEARLINE"
    }
  }

  logging {
    log_bucket = google_storage_bucket.cloudstorage002F1_log_bucket.name
  }
}
