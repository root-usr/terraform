resource "azurerm_resource_group" "rb4rg" {
  name     = var.rg_name
  location = var.rg_loc
}


data "azurerm_storage_account" "db4sa" {
  name                = var.sto_name4azmd
  resource_group_name = var.rg4sa
}


resource "azurerm_monitor_diagnostic_setting" "rb4amds" {
  name               = var.azmondiag_name
  target_resource_id = var.kvid4azmd
  storage_account_id = data.azurerm_storage_account.db4sa.id
  # log_analytics_workspace_id = xxxx [optional]

  enabled_log {
    category = "AuditEvent"

  }

  metric {
    category = "AllMetrics"
    enabled  = true

  }
}

#------------ variables ------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "azmondiag_name" { type = string }

variable "kvid4azmd" { type = string }

variable "sto_name4azmd" { type = string }

variable "rg4sa" { type = string }


#------------ output ------------#
