variable "stgname" {
  default     = "balramtruststg123"
  type        = string
  description = "Name of Storage account"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of Storage Account"
}

variable "account_replication_type" {
  default     = "LRS"
  type        = string
  description = "Type of account replication"
}

variable "account_tier" {
  default     = "Premium"
  type        = string
  description = "Type of account tier"
}

variable "common_tags" {
  default = {
    environment = "dev"
    owner       = "shivam"
    managedby   = "terraform"

  }
}