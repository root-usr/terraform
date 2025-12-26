resource "azurerm_resource_group" "kvrg" {
  name     = var.rg_name
  location = var.rg_loc
}

resource "random_string" "rstr" {
  length  = 3
  lower   = true
  numeric = true
  special = false
  upper   = false
}

data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  resource_group_name         = azurerm_resource_group.kvrg.name
  name                        = "${var.kv_name}-${random_string.rstr.result}"
  location                    = var.res_location
  sku_name                    = var.sku_name # supports standard & Premium (includes support for HSM backed keys)
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions     = ["Get", "List", "Update", "Create", "Delete", "Recover", "Backup", "Restore", "GetRotationPolicy", "SetRotationPolicy"]
    secret_permissions  = ["Get", "Set", "List", "Delete", "Recover", "Backup", "Restore", "Purge"]
    storage_permissions = ["Get"]
  }
}

#------------ variables ------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "kv_name" { type = string }

variable "sku_name" { type = string }

variable "res_location" { type = string }

#variable "kv_sec4wvm" { type = string }



#------------ output ------------#

output "o_kv_id" { value = azurerm_key_vault.kv.id }

output "o_kv_name" { value = azurerm_key_vault.kv.name }

output "o_kv_rg_name" {
  value = azurerm_resource_group.kvrg.name
}

