variable "project" {
  type        = string
  description = "GCP project name"
  default     = "sredhu37-test-12"
}

variable "api_list" {
  type        = set(string)
  description = "List of APIs to enable"
  default     = ["iam", "compute", "artifactregistry", "secretmanager", "container"]
}