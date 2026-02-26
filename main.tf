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

resource "google_storage_bucket" "cloudstorage002F1" {
  name     = "cloudstorage002f1-bucket"
  location = "US"

  uniform_bucket_level_access = false
}
