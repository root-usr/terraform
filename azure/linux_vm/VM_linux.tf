resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_loc
}

resource "azurerm_network_interface" "linuxVM-nic" {
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location
  name                = var.lvm_nic

  ip_configuration {
    name                          = "${var.rg_name}-linuxVM-ip-conf"
    subnet_id                     = var.sn-id
    private_ip_address_allocation = "Dynamic"
    # public_ip_address_id          = azurerm_public_ip.lvm-pip.id

  }
}

/*
resource "azurerm_public_ip" "lvm-pip" {
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location
  name                = var.lvm_pip
  allocation_method   = "Static"
  sku                 = "Standard"
} 
*/

resource "azurerm_linux_virtual_machine" "linux-vm" {
  resource_group_name = azurerm_resource_group.rg.name
  name                = var.lvm_name
  location            = var.res_location
  size                = var.lvm_size

  # Possible values are Regular and Spot. Defaults to Regular. Spot refer to spot instance
  priority = "Spot"

  # if priorty = spot. set eviction policy, Possible values are Deallocate and Delete  
  eviction_policy = "Deallocate"

  network_interface_ids = [
    azurerm_network_interface.linuxVM-nic.id,
  ]

  admin_username = var.lvm_user
  admin_ssh_key {
    username   = var.lvm_user
    public_key = azurerm_key_vault_secret.ssh_pvt.value

  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.lvm_sa_type
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  depends_on = [azurerm_network_interface.linuxVM-nic, /*azurerm_public_ip.lvm-pip*/]
}

#------------ variables ------------#
variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "sn-id" { type = string }

variable "lvm_nic" { type = string }

variable "lvm_pip" { type = string }

variable "lvm_name" { type = string }

variable "lvm_size" { type = string }

variable "lvm_sa_type" { type = string }

variable "lvm_user" { type = string }



