variable "network_security_group" {
  default     = "balramnsg"
  type        = string
  description = "Name of NSG"
}


variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of Resource Group"
}

variable "common_tags" {
  type = map(string)

  default = {
    environment = "dev"
    owner       = "shivam"
    managedby   = "terraform"
  }
}
