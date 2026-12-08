variable "project" {
  type        = string
  description = "GCP project name"
  default     = "sredhu37-test-12"
}

variable "creation_suffix" {
  type        = string
  description = "Suffix for each recreated environment"
  default     = "03"
}

locals {
  github_pool_id = "github-actions-pool-${var.creation_suffix}"
}