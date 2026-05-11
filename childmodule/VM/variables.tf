variable "linux_virtual_machine" {
  default     = "balramvm"
  type        = string
  description = "Name of Virtual machine"
}

variable "resource_group" {
  default     = "balramtrust"
  type        = string
  description = "Name of Resource Group"
}

variable "location" {
  default     = "Central India"
  type        = string
  description = "Location of Virtual Machine"
}


variable "vm_size" {
  default     = "Standard_D2as_v5"
  type        = string
  description = "Size of Virtual Machine"
}

variable "vm_admin_name" {
  default     = "adminuser"
  type        = string
  description = "vm_admin_name"
}

variable "vm_user_name" {
  default     = "adminuser"
  type        = string
  description = "vm_user_name"
}

variable "vm_caching" {
  default     = "ReadWrite"
  type        = string
  description = "os disk caching"
}


variable "vm_storage_account_type" {
  default     = "Standard_LRS"
  type        = string
  description = "vm_os_disk _storage_account_type"
}

variable "publisher" {
  default     = "Canonical"
  type        = string
  description = "vm_source_image_reference_ publisher"
}


variable "offer" {
  default     = "0001-com-ubuntu-server-jammy"
  type        = string
  description = "vm_source_image_reference_offer"

}

variable "image_version" {
  default = "latest"

  description = "vm_source_image_reference_version"
}

variable "sku" {
  default     = "22_04-lts"
  type        = string
  description = "vm_source_image_reference_sku"

}



