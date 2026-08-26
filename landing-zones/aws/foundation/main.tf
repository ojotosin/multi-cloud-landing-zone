locals {
  required_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
  })

  organizational_units = toset([
    "Security",
    "Infrastructure",
    "Workloads",
    "Data",
    "Sandbox",
    "Policy-Staging",
    "Suspended"
  ])
}

module "organizational_units" {
  for_each = var.enable_organization_hierarchy ? local.organizational_units : toset([])
  source   = "../../../modules/aws/organizational-unit"

  name      = each.value
  parent_id = var.organization_root_id
  tags      = local.required_tags
}

module "network" {
  source = "../../../modules/aws/networking"

  name                    = var.network_name
  vpc_cidr                = var.vpc_cidr
  subnets                 = var.subnets
  enable_nat_gateway      = var.enable_nat_gateway
  enable_flow_logs        = var.enable_flow_logs
  flow_log_retention_days = var.flow_log_retention_days
  flow_log_kms_key_arn    = var.flow_log_kms_key_arn
  tags                    = local.required_tags
}
