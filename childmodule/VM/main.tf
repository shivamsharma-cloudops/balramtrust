resource "azurerm_linux_virtual_machine" "example" {
  name                = var.linux_virtual_machine
  resource_group_name = var.resource_group
  location            = var.location
  size                = var.vm_size
  admin_username      = var.vm_admin_name
  network_interface_ids = [data.azurerm_network_interface.nicdata.id]

  admin_ssh_key {
    username   = var.vm_user_name
    public_key = file("C:/Users/JMD/.ssh/id_ed25519.pub")
  }

  os_disk {
    caching              = var.vm_caching
    storage_account_type = var.vm_storage_account_type
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.image_version
  }
}
 