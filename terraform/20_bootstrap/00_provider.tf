terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "8.12.0"
    }
  }

  backend "gcs" {
    bucket = "sredhu37-test-12-terraform-states"
    prefix = "20-bootstrap"
  }
}

provider "google" {
  project = "sredhu37-test-12"
  region  = "europe-west1"
  zone    = "europe-west1-c"
}
