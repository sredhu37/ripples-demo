data "google_project" "current" {
  project_id = var.project
}

module "artifact_registry" {
  source  = "GoogleCloudPlatform/artifact-registry/google"
  version = "~> 0.9"

  project_id    = var.project
  location      = var.region
  format        = "docker"
  repository_id = "ripples-demo"

  members = {
    writers = ["principalSet://iam.googleapis.com/projects/${data.google_project.current.number}/locations/global/workloadIdentityPools/${google_iam_workload_identity_pool.github.workload_identity_pool_id}/attribute.repository_id/${var.github_repository_id}"]
  }

  depends_on = [google_iam_workload_identity_pool_provider.github]
}
