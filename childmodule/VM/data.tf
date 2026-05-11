data "azurerm_network_interface" "nicdata" {
  name                = "balramnic"
  resource_group_name = var.resource_group
}

