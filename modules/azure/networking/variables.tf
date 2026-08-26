variable "name" {
  description = "Virtual network name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group created for the network."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "address_space" {
  description = "Virtual network CIDR ranges."
  type        = list(string)
  validation {
    condition     = length(var.address_space) > 0 && alltrue([for cidr in var.address_space : can(cidrnetmask(cidr))])
    error_message = "address_space must contain valid CIDRs."
  }
}

variable "dns_servers" {
  description = "Optional custom DNS servers."
  type        = list(string)
  default     = []
}

variable "subnets" {
  description = "Subnets and least-privilege NSG rules."
  type = map(object({
    address_prefixes                  = list(string)
    service_endpoints                 = optional(list(string), [])
    private_endpoint_network_policies = optional(string, "Enabled")
    delegation = optional(object({
      name         = string
      service_name = string
      actions      = list(string)
    }))
    security_rules = optional(list(object({
      name                                       = string
      priority                                   = number
      direction                                  = string
      access                                     = string
      protocol                                   = string
      source_port_range                          = string
      destination_port_range                     = string
      source_address_prefix                      = string
      destination_address_prefix                 = string
      source_application_security_group_ids      = optional(list(string), [])
      destination_application_security_group_ids = optional(list(string), [])
    })), [])
  }))
}

variable "create_log_analytics_workspace" {
  description = "Create a Log Analytics workspace for platform diagnostics."
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "Log Analytics retention in days."
  type        = number
  default     = 90
  validation {
    condition     = var.log_retention_days >= 30 && var.log_retention_days <= 730
    error_message = "log_retention_days must be between 30 and 730."
  }
}

variable "tags" {
  description = "Required governance tags."
  type        = map(string)
  validation {
    condition     = alltrue([for key in ["Environment", "Owner", "CostCenter", "ManagedBy"] : contains(keys(var.tags), key)])
    error_message = "tags must include Environment, Owner, CostCenter, and ManagedBy."
  }
}
