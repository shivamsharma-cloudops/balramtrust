resource "azurerm_storage_account" "stg1" {
  name                     = var.stgname
  resource_group_name      = var.resource_group
  location                 = var.location
  account_replication_type = var.account_replication_type
  account_tier             = var.account_tier
  tags                     = var.common_tags
}


