variable "virtual_network" {
  default     = "balramvnet"
  type        = string
  description = "Name of Virtual Network"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of Virtual Network"
}

variable "address_space" {
  default     = ["10.0.0.0/16"]
  type        = list(string)
  description = "Address of vnet space "
}

variable "common_tags" {
  type = map(string)

  default = {
    environment = "dev"
    owner       = "shivam"
    managedby   = "terraform"
  }
}
