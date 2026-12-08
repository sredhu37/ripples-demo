variable "project" {
  type        = string
  description = "Google Cloud project ID"
}

variable "region" {
  type        = string
  description = "Google Cloud region"
  default     = "europe-west1"
}

variable "api_list" {
  type        = set(string)
  description = "Project APIs to enable"
  default     = ["iam", "compute", "artifactregistry", "container"]
}
