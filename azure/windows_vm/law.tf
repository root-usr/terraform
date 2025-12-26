resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.res_location
}

resource "azurerm_log_analytics_workspace" "rb4law" {
  name                = var.law_name
  location            = var.res_location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_log_analytics_workspace_table" "rb4lawtab" {
  workspace_id            = azurerm_log_analytics_workspace.rb4law.id
  name                    = var.lawt_name
  retention_in_days       = 60
  total_retention_in_days = 180
}

resource "azurerm_log_analytics_datasource_windows_performance_counter" "rb4lawdswpc" {
  name                = var.lawdswpc_name
  resource_group_name = azurerm_resource_group.rg.name
  workspace_name      = azurerm_log_analytics_workspace.rb4law.name
  object_name         = "CPU"
  instance_name       = "*"
  counter_name        = "CPU"
  interval_seconds    = 10
}



#------------ variables ------------#
variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "law_name" { type = string }

variable "lawt_name" { type = string }

variable "lawdswpc_name" { type = string }



#------------ output ------------#

output "O_law_id" {
  value = azurerm_log_analytics_workspace.rb4law.id

}
