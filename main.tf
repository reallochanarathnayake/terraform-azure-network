// create a resource group
resource "azurerm_resource_group" "main" {
  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.tags
}

// create a virtual network (vnet)
resource "azurerm_virtual_network" "main" {
  name                = "${local.name_prefix}-vnet"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  address_space       = var.vnet_address_space
  tags                = local.tags
}

// create public and private subnets
resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = "${local.name_prefix}-${each.key}-snet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name

  address_prefixes = each.value
}

// network security groups for each subnet
resource "azurerm_network_security_group" "this" {
  for_each = var.subnets

  name = "${local.name_prefix}-${each.key}-nsg"
  resource_group_name = azurerm_resource_group.main.name
  location = azurerm_resource_group.main.location
  tags = local.tags
}

// attch network security groups with subnets
resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = var.subnets

  subnet_id = azurerm_subnet.this[each.key].id
  network_security_group_id = azurerm_network_security_group.this[each.key].id
}
