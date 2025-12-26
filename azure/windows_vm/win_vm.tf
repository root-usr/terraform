

resource "azurerm_network_interface" "rb4vnet" {
  name                = "${var.vm_name}-nic"
  location            = var.res_location
  resource_group_name = azurerm_resource_group.rb4rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.rb4sn.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "rb4winvm" {
  name                = var.vm_name
  resource_group_name = azurerm_resource_group.rb4rg.name
  location            = var.res_location
  size                = var.size
  admin_username      = var.admin_user
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.rb4vnet.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.versn
  }
}

# ------------------------ Variables  ------------------------ #

variable "vm_name" { type = string }
variable "admin_user" { type = string }

variable "admin_password" { 
  type = string
  sensitive = true
}

variable "publisher" {
  type        = string
  description = "The publisher of the Azure image (e.g., MicrosoftWindowsServer)"
}

variable "offer" {
  type        = string
  description = "The offer of the Azure image (e.g., WindowsServer)"
}

variable "sku" {
  type        = string
  description = "The SKU of the Azure image (e.g., 2016-Datacenter)"
}

variable "versn" {
  type        = string
  description = "The version of the Azure image (e.g., latest)"
}

variable "size" {
  type        = string
  description = "The size of the virtual machine (e.g., Standard_DS1_v2)"
}

variable "storage_account_type" {
  type        = string
  description = "The type of storage account for the OS disk (e.g., Standard_LRS, Premium_LRS)"
}

