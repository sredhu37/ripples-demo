resource "google_iam_workload_identity_pool" "github-actions-pool" {
  workload_identity_pool_id = local.github_pool_id
  display_name              = "Github actions pool"
  description               = "Identity pool operates in FEDERATION_ONLY mode"
  mode                      = "FEDERATION_ONLY"
}

resource "google_iam_workload_identity_pool_provider" "github-actions-provider" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github-actions-pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions-provider"
  display_name                       = "Github Actions provider"
  description                        = "GitHub Actions identity pool provider for CI"
  attribute_condition                = <<EOT
    assertion.repository_owner == "sredhu37" &&
    assertion.repository_owner_id == "8821336" &&
    attribute.repository == "sredhu37/ripples" &&
    attribute.repository_id == "1438972823"
EOT
  attribute_mapping = {
    "google.subject"          = "assertion.sub"
    "attribute.actor"         = "assertion.actor"
    "attribute.aud"           = "assertion.aud"
    "attribute.repository"    = "assertion.repository"
    "attribute.repository_id" = "assertion.repository_id"
  }
  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}