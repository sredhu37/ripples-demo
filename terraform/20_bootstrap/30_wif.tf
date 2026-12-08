resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "github-actions-pool"
  display_name              = "GitHub Actions pool"
  mode                      = "FEDERATION_ONLY"
}

resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions-provider"
  display_name                       = "GitHub Actions provider"
  attribute_condition                = "assertion.repository_owner == ${jsonencode(var.github_owner)} && assertion.repository_owner_id == ${jsonencode(var.github_owner_id)} && assertion.repository == ${jsonencode(var.github_repository)} && assertion.repository_id == ${jsonencode(var.github_repository_id)}"

  attribute_mapping = {
    "google.subject"                = "assertion.sub"
    "attribute.repository"          = "assertion.repository"
    "attribute.repository_id"       = "assertion.repository_id"
    "attribute.repository_owner"    = "assertion.repository_owner"
    "attribute.repository_owner_id" = "assertion.repository_owner_id"
  }

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}
