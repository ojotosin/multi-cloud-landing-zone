output "management_group_ids" {
  description = "Created management group IDs."
  value = {
    platform      = try(module.platform_management_group[0].id, null)
    landing_zones = try(module.landing_zones_management_group[0].id, null)
    sandbox       = try(module.sandbox_management_group[0].id, null)
  }
}

output "virtual_network_id" {
  description = "Foundation VNet ID."
  value       = module.network.virtual_network_id
}

output "subnet_ids" {
  description = "Foundation subnet IDs."
  value       = module.network.subnet_ids
}
