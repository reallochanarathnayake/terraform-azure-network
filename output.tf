output "resource_roup_name" {
  value = azurerm_resource_group.main.name
}

output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

// retrieve all subnets id values
output "subnet_ids" {
  value = { for k, s in azurerm_subnet.this : k => s.id }
}
