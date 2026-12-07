variable "customer_code" {
  description = "Customer code for naming convention"
  type        = string
}

variable "environment" {
  description = "Environment (DEV, PROD, etc.)"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "location" {
  description = "The Azure region"
  type        = string
}

variable "common_tags" {
  description = "Common tags to apply to all ACRs"
  type        = map(string)
  default     = {}
}

variable "acr_configs" {
  description = "Configuration for multiple ACRs"
  type = map(object({
    acr_name                      = string
    sku                           = string
    admin_enabled                 = bool
    public_network_access_enabled = bool
    tags                          = map(string)
    georeplications = list(object({
      location                  = string
      zone_redundancy_enabled   = optional(bool, false)
      regional_endpoint_enabled = optional(bool, false)
    }))
  }))
  default = {}
}
