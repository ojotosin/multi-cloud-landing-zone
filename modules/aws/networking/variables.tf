variable "name" {
  description = "Name prefix for network resources."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]$", var.name))
    error_message = "name must be 3-32 lowercase alphanumeric or hyphen characters."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR."
  }
}

variable "subnets" {
  description = "Map of public and private subnets. Every private-subnet AZ requires a public subnet when NAT is enabled."
  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
    tags              = optional(map(string), {})
  }))

  validation {
    condition     = length(var.subnets) >= 2 && alltrue([for subnet in values(var.subnets) : can(cidrnetmask(subnet.cidr_block))])
    error_message = "Define at least two subnets and use valid IPv4 CIDRs."
  }
}

variable "enable_nat_gateway" {
  description = "Create one NAT gateway per Availability Zone used by private subnets."
  type        = bool
  default     = true
}

variable "enable_flow_logs" {
  description = "Publish all VPC flow logs to CloudWatch Logs."
  type        = bool
  default     = true
}

variable "flow_log_retention_days" {
  description = "CloudWatch retention period for VPC flow logs."
  type        = number
  default     = 90
  validation {
    condition     = contains([30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, 3653], var.flow_log_retention_days)
    error_message = "Use a CloudWatch Logs-supported retention period of at least 30 days."
  }
}

variable "flow_log_kms_key_arn" {
  description = "Optional customer-managed KMS key ARN for flow-log encryption."
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags applied to resources."
  type        = map(string)

  validation {
    condition     = alltrue([for key in ["Environment", "Owner", "CostCenter", "ManagedBy"] : contains(keys(var.tags), key)])
    error_message = "tags must include Environment, Owner, CostCenter, and ManagedBy."
  }
}
