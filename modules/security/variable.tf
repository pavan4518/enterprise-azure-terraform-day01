variable "nsgs" {
  type        = map(any)
  description = "Map of NSG names to configuration objects"
}

variable "location" {
  type        = string
  description = "Azure region for the Network Security Groups"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}