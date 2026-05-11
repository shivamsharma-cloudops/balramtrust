resource "azurerm_key_vault" "keyvault" {
  name                = var.key_vault
  resource_group_name = var.resource_group
  location            = var.location
  sku_name            = var.sku_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
}


