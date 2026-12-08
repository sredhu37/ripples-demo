module "artifact_registry" {
  source  = "GoogleCloudPlatform/artifact-registry/google"
  version = "~> 0.9"

  project_id    = var.project
  location      = var.region
  format        = "docker"
  repository_id = "ripples-demo"
}
