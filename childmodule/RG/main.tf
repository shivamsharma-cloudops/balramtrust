resource "azurerm_resource_group" "RG" {
  name       = var.resource_group
  location   = var.location
  managed_by = var.managed_by

  tags = var.common_tags
}
