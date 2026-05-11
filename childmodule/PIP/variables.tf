variable "public_ip" {
  default     = "balrampip"
  type        = string
  description = "Name of Public IP"
}

variable "allocation_method" {
  default     = "Static"
  type        = string
  description = "Type of allocation method"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of pip"
}

variable "common_tags" {
  default = {
    environment = "dev"
    owner       = "shivam"
    managedby   = "terraform"
  }
}