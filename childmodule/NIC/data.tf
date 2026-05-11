data "azurerm_subnet" "subnetdata" {
  name                 = "subnetfrontend"
  virtual_network_name = "balramvnet"
  resource_group_name  = "balramtrust"
}
