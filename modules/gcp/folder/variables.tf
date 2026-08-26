variable "display_name" {
  description = "Folder display name."
  type        = string
  validation {
    condition     = length(trimspace(var.display_name)) >= 3
    error_message = "display_name must contain at least three characters."
  }
}

variable "parent" {
  description = "Parent organization or folder in organizations/123 or folders/123 form."
  type        = string
  validation {
    condition     = can(regex("^(organizations|folders)/[0-9]+$", var.parent))
    error_message = "parent must use organizations/ID or folders/ID format."
  }
}

variable "deletion_protection" {
  description = "Prevent accidental folder deletion."
  type        = bool
  default     = true
}
