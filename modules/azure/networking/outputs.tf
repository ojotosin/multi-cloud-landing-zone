output "resource_group_id" {
  description = "Network resource group ID."
  value       = azurerm_resource_group.this.id
}

output "virtual_network_id" {
  description = "Virtual network ID."
  value       = azurerm_virtual_network.this.id
}

output "subnet_ids" {
  description = "Subnet IDs keyed by subnet name."
  value       = { for key, subnet in azurerm_subnet.this : key => subnet.id }
}

output "log_analytics_workspace_id" {
  description = "Log Analytics workspace ID when created."
  value       = try(azurerm_log_analytics_workspace.this[0].id, null)
}
