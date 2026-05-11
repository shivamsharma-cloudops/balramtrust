resource "azurerm_network_interface" "example" {
  name                = var.network_interface
  location            = var.location
  resource_group_name = var.resource_group

  ip_configuration {
    name                          = var.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.subnetdata.id
    private_ip_address_allocation = var.private_ip_address_allocation
  }
}

