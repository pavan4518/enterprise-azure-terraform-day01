variable "location" {
  description = "Azure region for VM deployment"
  type        = string
}

variable "resource_group_name" {
  description = "Existing Azure Resource Group"
  type        = string
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Linux VM administrator username"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for Linux authentication"
  type        = string
}

variable "vms" {
  description = "Map of virtual machines and their subnet IDs"
  type = map(object({
    subnet_id = string
  }))
}