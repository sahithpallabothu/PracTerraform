output "vm_name" {
  description = "The name of the virtual machine."
  value       = azurerm_windows_virtual_machine.prac_vm.name
  
}

output "vnet_id" {
  description = "The ID of the virtual network."
  value       = azurerm_virtual_network.virtual_network.id
}

output "vnet_name" {
  description = "The name of the virtual network."
  value       = azurerm_virtual_network.virtual_network.name  
}

output "subnet_id" {
  description = "The ID of the subnet."
  value       = azurerm_subnet.az_subnet.id
}

output "public_ip_address" {
  description = "The public IP address of the virtual machine."
  value       = azurerm_public_ip.public_ip.ip_address
  
}

output "nsg_id" {
  description = "The ID of the network security group."
  value       = azurerm_network_security_group.nsg.id  
}
