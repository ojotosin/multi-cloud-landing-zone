output "folder_ids" {
  description = "Created organization folder IDs."
  value = {
    security       = try(module.security_folder[0].id, null)
    infrastructure = try(module.infrastructure_folder[0].id, null)
    workloads      = try(module.workloads_folder[0].id, null)
    sandbox        = try(module.sandbox_folder[0].id, null)
  }
}

output "network_id" {
  description = "Foundation VPC ID."
  value       = module.network.network_id
}

output "subnet_ids" {
  description = "Foundation subnet IDs."
  value       = module.network.subnet_ids
}
