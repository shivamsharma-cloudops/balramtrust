module "azurerm_resource_group" {
  source         = "../../childmodule/RG"
  resource_group = "balramtrust"
  location       = "Central India"
}

module "azurerm_storage_account" {
  depends_on               = [module.azurerm_resource_group]
  source                   = "../../childmodule/STG"
  stgname                  = "balramtruststg123"
  resource_group           = "balramtrust"
  location                 = "Central India"
  account_replication_type = "LRS"
  account_tier             = "Premium"
}

module "azurerm_virtual_network" {
  depends_on      = [module.azurerm_resource_group]
  source          = "../../childmodule/Vnet"
  virtual_network = "balramvnet"
  resource_group  = "balramtrust"
  location        = "Central India"
  address_space   = ["10.0.0.0/16"]
}

module "azurerm_subnet_frontend" {
  depends_on       = [module.azurerm_virtual_network]
  source           = "../../childmodule/Subnetfrontend"
  subnet_frontend  = "subnetfrontend"
  resource_group   = "balramtrust"
  address_prefixes = ["10.0.2.0/24"]
  virtual_network  = "balramvnet"
}

module "azurerm_subnet_backend" {
  depends_on       = [module.azurerm_virtual_network]
  source           = "../../childmodule/Subnetbackend"
  subnet_backend   = "subnetbackend"
  resource_group   = "balramtrust"
  address_prefixes = ["10.0.1.0/24"]
  virtual_network  = "balramvnet"
}

module "azurerm_public_ip" {
  depends_on        = [module.azurerm_resource_group, ]
  source            = "../../childmodule/PIP"
  public_ip         = "balrampip"
  resource_group    = "balramtrust"
  location          = "Central India"
  allocation_method = "Static"
}

module "azurerm_network_security_group" {
  depends_on             = [module.azurerm_resource_group]
  source                 = "../../childmodule/NSG"
  network_security_group = "balramnsg"
  resource_group         = "balramtrust"
  location               = "Central India"
}

module "azurerm_network_interface" {

  depends_on                    = [module.azurerm_subnet_frontend, module.azurerm_public_ip, module.azurerm_subnet_backend]
  source                        = "../../childmodule/NIC"
  network_interface             = "balramnic"
  resource_group                = "balramtrust"
  location                      = "Central India"
  ip_configuration_name         = "internal"
  private_ip_address_allocation = "Dynamic"
}

module "azurerm_linux_virtual_machine" {
  depends_on              = [module.azurerm_network_interface, module.azurerm_network_security_group, module.azurerm_resource_group, module.azurerm_public_ip]
  source                  = "../../childmodule/VM"
  linux_virtual_machine   = "balramvm"
  resource_group          = "balramtrust"
  location                = "Central India"
  vm_size                 = "Standard_D2as_v5"
  vm_admin_name           = "adminuser"
  vm_user_name            = "adminuser"
  vm_caching              = "ReadWrite"
  vm_storage_account_type = "Standard_LRS"
  publisher               = "Canonical"
  offer                   = "0001-com-ubuntu-server-jammy"
  image_version           = "latest"
  sku                     = "22_04-lts"
}

module "azurerm_key_vault" {
  depends_on     = [module.azurerm_resource_group]
  source         = "../../childmodule/Keyvault"
  key_vault      = "balramkeyvault"
  location       = "central india"
  resource_group = "balramtrust"
  sku_name       = "standard"
}