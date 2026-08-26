variable "project_id" {
  description = "Host project for the foundation VPC."
  type        = string
}

variable "organization_id" {
  description = "Numeric GCP organization ID."
  type        = string
  default     = null
}

variable "default_region" {
  description = "Default Google Cloud region."
  type        = string
  default     = "us-central1"
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "enable_folder_hierarchy" {
  description = "Create the standard organization folders."
  type        = bool
  default     = false
}

variable "network_name" {
  description = "Foundation VPC name."
  type        = string
}

variable "routing_mode" {
  description = "VPC dynamic routing mode."
  type        = string
  default     = "GLOBAL"
}

variable "delete_default_routes_on_create" {
  description = "Remove Google-created default routes."
  type        = bool
  default     = true
}

variable "create_default_internet_route" {
  description = "Create an explicit internet route."
  type        = bool
  default     = false
}

variable "subnets" {
  description = "Regional subnets."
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
}

variable "enable_flow_logs" {
  description = "Enable subnet flow logs."
  type        = bool
  default     = true
}

variable "flow_log_sampling" {
  description = "Flow-log sampling rate."
  type        = number
  default     = 0.5
}

variable "enable_iap_ssh" {
  description = "Allow IAP-based SSH to tagged instances."
  type        = bool
  default     = false
}

variable "iap_ssh_target_tags" {
  description = "IAP SSH target tags."
  type        = list(string)
  default     = ["iap-ssh"]
}

variable "firewall_rules" {
  description = "Explicit firewall rules."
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
    allow                   = optional(list(object({ protocol = string, ports = optional(list(string)) })), [])
    deny                    = optional(list(object({ protocol = string, ports = optional(list(string)) })), [])
  }))
  default = {}
}
