variable "subscription_id" {
  description = "Platform subscription GUID."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant GUID."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "eastus"
}

variable "environment" {
  description = "Environment."
  type        = string
}

variable "organization_prefix" {
  description = "Short organization prefix."
  type        = string
}

variable "enable_management_group_hierarchy" {
  description = "Create top-level management groups."
  type        = bool
  default     = false
}

variable "parent_management_group_id" {
  description = "Parent management group resource ID."
  type        = string
  default     = null
}

variable "network_name" {
  description = "Virtual network name."
  type        = string
}

variable "network_resource_group_name" {
  description = "Network resource group name."
  type        = string
}

variable "address_space" {
  description = "Virtual network CIDRs."
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional custom DNS servers."
  type        = list(string)
  default     = []
}
variable "subnets" {
  description = "Subnet definitions."
  type = map(object({
    address_prefixes                  = list(string)
    service_endpoints                 = optional(list(string), [])
    private_endpoint_network_policies = optional(string, "Enabled")
    delegation                        = optional(object({ name = string, service_name = string, actions = list(string) }))
    security_rules = optional(list(object({
      name                                       = string, priority = number, direction = string, access = string, protocol = string,
      source_port_range                          = string, destination_port_range = string,
      source_address_prefix                      = string, destination_address_prefix = string,
      source_application_security_group_ids      = optional(list(string), []),
      destination_application_security_group_ids = optional(list(string), [])
    })), [])
  }))
}
variable "create_log_analytics_workspace" {
  description = "Create Log Analytics workspace."
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "Log retention."
  type        = number
  default     = 90
}

variable "tags" {
  description = "Governance tags."
  type        = map(string)
}
