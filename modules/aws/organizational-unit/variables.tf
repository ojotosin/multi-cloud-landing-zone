variable "name" {
  description = "Name of the organizational unit."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) >= 2
    error_message = "Organizational unit names must contain at least two characters."
  }
}

variable "parent_id" {
  description = "AWS Organizations root or parent organizational unit ID."
  type        = string

  validation {
    condition     = can(regex("^(r-[a-z0-9]+|ou-[a-z0-9]+-[a-z0-9]+)$", var.parent_id))
    error_message = "parent_id must be an AWS Organizations root or organizational unit ID."
  }
}

variable "tags" {
  description = "Tags applied to the organizational unit."
  type        = map(string)
  default     = {}
}
