output "vm_ids" {
  description = "Map of VM names and their Azure resource IDs"
  value = {
    for name, vm in azurerm_linux_virtual_machine.vm :
    name => vm.id
  }
}

output "vm_private_ips" {
  description = "Map of VM names and private IP addresses"
  value = {
    for name, nic in azurerm_network_interface.nic :
    name => nic.private_ip_address
  }
}

output "nic_ids" {
  description = "Map of VM names and network interface IDs"
  value = {
    for name, nic in azurerm_network_interface.nic :
    name => nic.id
  }
}