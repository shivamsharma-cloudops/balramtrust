resource "azurerm_subnet" "subnetfront" {
  name                 = var.subnet_frontend
  resource_group_name  = var.resource_group
  virtual_network_name = var.virtual_network
  address_prefixes     = var.address_prefixes
}
