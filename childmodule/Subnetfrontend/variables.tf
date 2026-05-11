variable "subnet_frontend" {
  default = "subnetfrontend"
  type = string
  description = "Name of Subnet-frontend"
}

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


variable "address_prefixes" {
  default     = ["10.0.2.0/24"]
  type        = list(string)
  description = "Address of subnet space "
}


