variable "key_vault" {
  default     = "balramkeyvault"
  type        = string
  description = "Name of Key vault"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of Keyvault"
}

variable "sku_name" {
  default     = "standard"
  type        = string
  description = "Sku name of Key Vault"
}
