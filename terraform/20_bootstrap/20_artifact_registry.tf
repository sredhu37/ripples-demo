data "google_project" "current" {
  project_id = var.project
}

module "artifact_registry" {
  source  = "GoogleCloudPlatform/artifact-registry/google"
  version = "~> 0.9"

  project_id    = var.project
  location      = "europe-west1"
  format        = "docker"
  repository_id = "ripples-demo"

}
