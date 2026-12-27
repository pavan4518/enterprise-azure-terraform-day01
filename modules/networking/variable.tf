variable "vnet_name" {
  type        = string
  description = "Name of the Azure Virtual Network"
}

variable "location" {
  type        = string
  description = "Azure region for the VNet and subnets"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space CIDRs for the VNet"
}

variable "subnets" {
  type        = map(string)
  description = "Map of subnet names to CIDR prefixes"
}