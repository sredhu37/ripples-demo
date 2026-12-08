variable "project" {
  type        = string
  description = "Google Cloud project ID"
}

variable "github_owner" {
  type        = string
  description = "GitHub repository owner login"
}

variable "github_owner_id" {
  type        = string
  description = "Numeric GitHub owner ID as a string"
}

variable "github_repository" {
  type        = string
  description = "Full GitHub repository name, owner/repository"
}

variable "github_repository_id" {
  type        = string
  description = "Numeric GitHub repository ID as a string"
}

variable "region" {
  type        = string
  description = "Google Cloud region"
  default     = "europe-west1"
}
