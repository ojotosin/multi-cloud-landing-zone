variable "aws_region" {
  description = "AWS region for regional foundation resources."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name."
  type        = string
  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "environment must be dev, test, staging, or prod."
  }
}

variable "enable_organization_hierarchy" {
  description = "Create the standard OUs from an AWS Organizations management account."
  type        = bool
  default     = false
}

variable "organization_root_id" {
  description = "AWS Organizations root ID. Required when organization hierarchy is enabled."
  type        = string
  default     = null
}

variable "network_name" {
  description = "Foundation VPC name."
  type        = string
}

variable "vpc_cidr" {
  description = "Foundation VPC CIDR."
  type        = string
}

variable "subnets" {
  description = "Public and private subnet definitions."
  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
    tags              = optional(map(string), {})
  }))
}

variable "enable_nat_gateway" {
  description = "Create one NAT gateway for each private-subnet AZ."
  type        = bool
  default     = true
}

variable "enable_flow_logs" {
  description = "Enable VPC flow logs."
  type        = bool
  default     = true
}

variable "flow_log_retention_days" {
  description = "CloudWatch flow-log retention."
  type        = number
  default     = 90
}

variable "flow_log_kms_key_arn" {
  description = "Optional KMS key ARN for flow-log encryption."
  type        = string
  default     = null
}

variable "tags" {
  description = "Governance tags. Owner and CostCenter are required by the network module."
  type        = map(string)
}
