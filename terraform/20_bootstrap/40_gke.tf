data "google_client_config" "default" {}

provider "kubernetes" {
  host                   = "https://${module.gke.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(module.gke.ca_certificate)
}

module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google"
  version = "47.1.0"

  project_id          = var.project
  name                = "gke-test-1"
  region              = var.region
  zones               = ["${var.region}-b", "${var.region}-c", "${var.region}-d"]
  network             = "default"
  subnetwork          = "default"
  ip_range_pods       = null
  ip_range_services   = null
  deletion_protection = false

  node_pools = [
    {
      name               = "default-node-pool"
      machine_type       = "e2-medium"
      node_locations     = "${var.region}-b,${var.region}-c"
      min_count          = 1
      max_count          = 10
      spot               = true
      preemptible        = false
      initial_node_count = 2
    }
  ]
}
