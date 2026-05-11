variable "resource_group" {
default = "balramtrust"
type = string
description = "Name of Resource Group"
}

variable "location" {
  default = "Central India"
  type = string
  description = "Location of Resource Group"
}




variable "common_tags" {
  type = map(string)

  default = {
    environment = "dev"
    owner       = "shivam"
  }
}



variable "managed_by" {
  default = "Shivam"
  type = string
  description = "Managed by"
}