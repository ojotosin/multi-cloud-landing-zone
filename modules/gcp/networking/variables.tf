variable "project_id" {
  description = "Project hosting the VPC network."
  type        = string
}

variable "name" {
  description = "Network name."
  type        = string
  validation {
    condition     = can(regex("^[a-z]([-a-z0-9]{0,61}[a-z0-9])?$", var.name))
    error_message = "name must be a valid GCP resource name."
  }
}

variable "description" {
  description = "Network description."
  type        = string
  default     = "Managed by Terraform"
}

variable "routing_mode" {
  description = "REGIONAL or GLOBAL dynamic routing mode."
  type        = string
  default     = "GLOBAL"
  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.routing_mode)
    error_message = "routing_mode must be REGIONAL or GLOBAL."
  }
}

variable "delete_default_routes_on_create" {
  description = "Delete automatically created default routes."
  type        = bool
  default     = true
}

variable "create_default_internet_route" {
  description = "Create an explicit default internet route."
  type        = bool
  default     = false
}

variable "subnets" {
  description = "Regional subnet definitions."
  type = map(object({
    region                = string
    ip_cidr_range         = string
    private_google_access = optional(bool, true)
    purpose               = optional(string, "PRIVATE")
    role                  = optional(string)
    secondary_ip_ranges = optional(list(object({
      range_name    = string
      ip_cidr_range = string
    })), [])
  }))
  validation {
    condition     = length(var.subnets) > 0 && alltrue([for subnet in values(var.subnets) : can(cidrnetmask(subnet.ip_cidr_range))])
    error_message = "Define at least one subnet with a valid CIDR."
  }
}

variable "enable_flow_logs" {
  description = "Enable VPC flow logs on every subnet."
  type        = bool
  default     = true
}

variable "flow_log_aggregation_interval" {
  description = "Flow-log aggregation interval."
  type        = string
  default     = "INTERVAL_5_SEC"
}

variable "flow_log_sampling" {
  description = "Flow-log sampling rate from 0 to 1."
  type        = number
  default     = 0.5
  validation {
    condition     = var.flow_log_sampling >= 0 && var.flow_log_sampling <= 1
    error_message = "flow_log_sampling must be between 0 and 1."
  }
}

variable "enable_iap_ssh" {
  description = "Allow SSH only through Identity-Aware Proxy to tagged instances."
  type        = bool
  default     = false
}

variable "iap_ssh_target_tags" {
  description = "Network tags eligible for IAP SSH."
  type        = list(string)
  default     = ["iap-ssh"]
}

variable "firewall_rules" {
  description = "Explicit custom firewall rules. GCP implied deny ingress remains in effect."
  type = map(object({
    direction               = string
    priority                = optional(number, 1000)
    description             = optional(string, "Managed by Terraform")
    source_ranges           = optional(list(string))
    destination_ranges      = optional(list(string))
    source_tags             = optional(list(string))
    target_tags             = optional(list(string))
    source_service_accounts = optional(list(string))
    target_service_accounts = optional(list(string))
    allow = optional(list(object({
      protocol = string
      ports    = optional(list(string))
    })), [])
    deny = optional(list(object({
      protocol = string
      ports    = optional(list(string))
    })), [])
  }))
  default = {}

  validation {
    condition     = alltrue([for rule in values(var.firewall_rules) : contains(["INGRESS", "EGRESS"], rule.direction) && ((length(rule.allow) > 0) != (length(rule.deny) > 0))])
    error_message = "Each firewall rule must use INGRESS or EGRESS and define exactly one of allow or deny."
  }
}
