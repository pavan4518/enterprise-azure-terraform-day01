variable "subscription_id" {
  description = "The Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Azure region for the development resources"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for Linux VM authentication"
  type        = string
  sensitive   = true
}