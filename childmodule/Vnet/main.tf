resource "azurerm_virtual_network" "name" {
  name                = var.virtual_network
  location            = var.location
  resource_group_name = var.resource_group
  address_space       = var.address_space
  tags                = var.common_tags
}

