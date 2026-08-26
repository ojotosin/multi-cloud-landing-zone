variable "name" {
  description = "Stable management group identifier."
  type        = string
  validation {
    condition     = can(regex("^[A-Za-z0-9-_().]{2,90}$", var.name))
    error_message = "name must be a valid Azure management group identifier."
  }
}

variable "display_name" {
  description = "Human-readable management group name."
  type        = string
}

variable "parent_management_group_id" {
  description = "Full resource ID of the parent management group."
  type        = string
  default     = null
}

variable "subscription_ids" {
  description = "Subscription GUIDs assigned to the management group."
  type        = list(string)
  default     = []
}
