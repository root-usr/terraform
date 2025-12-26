resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_loc
}

resource "azurerm_public_ip" "wvm-pip" {
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location
  name                = var.wvm_pip
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "windows-nic" {
  resource_group_name = azurerm_resource_group.rg.name
  name                = var.wvm_nic
  location            = var.res_location


  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.sn-id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.wvm-pip.id
  }
}

data "azurerm_key_vault" "rb4kv" {
  name                = var.kv_name
  resource_group_name = var.kv_rg_name
}

data "azurerm_key_vault_secret" "rb4kvsec" {
  name         = var.kv_sec4wvm
  key_vault_id = data.azurerm_key_vault.rb4kv.id
}

resource "azurerm_windows_virtual_machine" "win-vm" {
  name                = var.wvm_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location
  size                = var.wvm_size
  admin_username      = var.wvm_user
  admin_password      = data.azurerm_key_vault_secret.rb4kvsec.value
  network_interface_ids = [
    azurerm_network_interface.windows-nic.id, azurerm_public_ip.win-pip,
  ]

  /*
  # Possible values are Regular and Spot. Defaults to Regular. Spot refer to spot instance
  priority = "Spot"

  # if priorty = spot. set eviction policy, Possible values are Deallocate and Delete  
  eviction_policy = "Deallocate"
  */

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.wvm_sa_type
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  /* # ►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►►► enable boot diagnostics ◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄ #

  boot_diagnostics {
    storage_account_uri = var.sto_endpoint # azurerm_storage_account.sa.primary_blob_endpoint
  }


in case where you want to enable 'boot_diagnostics' only if there is storage account pre-exist, use the below dynamic block

the script in the dynamic block checks the value of variable 'var.boot_diagnostics_sa_uri', if value is null it will skip the execution of block.
  
if value is not null, the dynamic block will be executed againts the value of the variable 
  
i;e it will enable 'boot_diagnostics' feature and assign the uri of the storage account in the variable 'boot_diagnostics_sa_uri'
  
This also allows the script to be useful in cases where you only want to provision a VM w/o 'boot_diagnostics' feature enabled

*/

  # ►►►►►►►►►►►►►►►►►►►►►►►►►► enable boot diagnostics conditionally ◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄◄ #

  dynamic "boot_diagnostics" {
    for_each = var.sauri4bootdia == null ? [] : [0]
    content {
      storage_account_uri = var.sauri4bootdia
    }
  }
}

#------------ variables ------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }


variable "kv_name" { type = string }

variable "kv_rg_name" { type = string }

variable "kv_sec4wvm" { type = string }


variable "sn-id" { type = string }

variable "wvm_size" { type = string }

variable "wvm_name" { type = string }

variable "wvm_pip" { type = string }

variable "wvm_nic" { type = string }

variable "wvm_user" { type = string }

variable "wvm_sa_type" { type = string }

variable "sauri4bootdia" { type = string }

#------------ output ------------#

output "vm-id" { value = azurerm_windows_virtual_machine.win-vm.id }
