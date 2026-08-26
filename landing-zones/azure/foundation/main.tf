locals {
  required_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
  })
}

module "platform_management_group" {
  count  = var.enable_management_group_hierarchy ? 1 : 0
  source = "../../../modules/azure/management-group"

  name                       = "${var.organization_prefix}-platform"
  display_name               = "Platform"
  parent_management_group_id = var.parent_management_group_id
}

module "landing_zones_management_group" {
  count  = var.enable_management_group_hierarchy ? 1 : 0
  source = "../../../modules/azure/management-group"

  name                       = "${var.organization_prefix}-landing-zones"
  display_name               = "Landing Zones"
  parent_management_group_id = var.parent_management_group_id
}

module "sandbox_management_group" {
  count  = var.enable_management_group_hierarchy ? 1 : 0
  source = "../../../modules/azure/management-group"

  name                       = "${var.organization_prefix}-sandbox"
  display_name               = "Sandbox"
  parent_management_group_id = var.parent_management_group_id
}

module "network" {
  source = "../../../modules/azure/networking"

  name                           = var.network_name
  resource_group_name            = var.network_resource_group_name
  location                       = var.location
  address_space                  = var.address_space
  dns_servers                    = var.dns_servers
  subnets                        = var.subnets
  create_log_analytics_workspace = var.create_log_analytics_workspace
  log_retention_days             = var.log_retention_days
  tags                           = local.required_tags
}
