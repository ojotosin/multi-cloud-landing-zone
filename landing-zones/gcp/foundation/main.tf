module "security_folder" {
  count  = var.enable_folder_hierarchy ? 1 : 0
  source = "../../../modules/gcp/folder"

  display_name        = "Security"
  parent              = "organizations/${var.organization_id}"
  deletion_protection = true
}

module "infrastructure_folder" {
  count  = var.enable_folder_hierarchy ? 1 : 0
  source = "../../../modules/gcp/folder"

  display_name        = "Infrastructure"
  parent              = "organizations/${var.organization_id}"
  deletion_protection = true
}

module "workloads_folder" {
  count  = var.enable_folder_hierarchy ? 1 : 0
  source = "../../../modules/gcp/folder"

  display_name        = "Workloads"
  parent              = "organizations/${var.organization_id}"
  deletion_protection = true
}

module "sandbox_folder" {
  count  = var.enable_folder_hierarchy ? 1 : 0
  source = "../../../modules/gcp/folder"

  display_name        = "Sandbox"
  parent              = "organizations/${var.organization_id}"
  deletion_protection = false
}

module "network" {
  source = "../../../modules/gcp/networking"

  project_id                       = var.project_id
  name                             = var.network_name
  description                      = "${var.environment} landing-zone foundation network"
  routing_mode                     = var.routing_mode
  delete_default_routes_on_create  = var.delete_default_routes_on_create
  create_default_internet_route    = var.create_default_internet_route
  subnets                          = var.subnets
  enable_flow_logs                 = var.enable_flow_logs
  flow_log_sampling                = var.flow_log_sampling
  enable_iap_ssh                   = var.enable_iap_ssh
  iap_ssh_target_tags              = var.iap_ssh_target_tags
  firewall_rules                   = var.firewall_rules
}
