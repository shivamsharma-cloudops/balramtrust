variable "ip_configuration_name" {
  default     = "internal"
  type        = string
  description = "name of ip config"
}

variable "private_ip_address_allocation" {
  default     = "Dynamic"
  type        = string
  description = "type of private_ip_address_allocation"
}

variable "network_interface" {
  default     = "balramnic"
  type        = string
  description = "Name of NIC"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of NIC"
}
