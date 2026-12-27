output "nsg_ids" {
  description = "Map of NSG names to their Azure resource IDs"
  value = {
    for name, nsg in azurerm_network_security_group.nsg :
    name => nsg.id
  }
}

output "nsg_names" {
  description = "Map of NSG keys to their Azure resource names"
  value = {
    for name, nsg in azurerm_network_security_group.nsg :
    name => nsg.name
  }
}