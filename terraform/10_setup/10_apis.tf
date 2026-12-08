resource "google_project_service" "project" {
  for_each = var.api_list
  project  = var.project
  service  = "${each.value}.googleapis.com"

  timeouts {
    create = "30m"
    update = "40m"
  }
}
