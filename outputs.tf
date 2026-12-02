output "resource_group_name" {
  description = "The name of the Azure Resource Group."
  value       = azurerm_resource_group.rg.name
}

output "vnet_name" {
  description = "The name of the Virtual Network."
  value       = azurerm_virtual_network.vnet.name
}

output "subnet_name" {
  description = "The name of the Subnet."
  value       = azurerm_subnet.subnet.name
}

output "nsg_name" {
  description = "The name of the Network Security Group."
  value       = azurerm_network_security_group.nsg.name
}

output "location" {
  description = "The Azure deployment region."
  value       = azurerm_resource_group.rg.location
}

output "public_ip_address" {
  description = "The public IP address of the virtual machine."
  value       = azurerm_public_ip.public_ip.ip_address
}

output "vm_name" {
  description = "The name of the virtual machine."
  value       = azurerm_linux_virtual_machine.vm.name
}

