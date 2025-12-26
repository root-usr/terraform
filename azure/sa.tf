
resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_loc
}

# Generate random value for the storage account name
resource "random_string" "rs" {
  length  = 3
  lower   = true
  numeric = true
  special = false
  upper   = false
}

resource "azurerm_storage_account" "sa" {
  resource_group_name      = azurerm_resource_group.rg.name
  name                     = "${var.storage_name}${random_string.rs.result}"
  location                 = var.res_location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
  account_kind             = var.account_kind
  access_tier              = var.access_tier

  /* static_website {
    index_document = "index.html"
  }*/
}

resource "azurerm_storage_container" "sc" {
  name                 = var.sc4tfstate
  storage_account_name = azurerm_storage_account.sa.name
}

resource "azurerm_storage_container" "sc2" {
  name                 = var.sc4scripts
  storage_account_name = azurerm_storage_account.sa.name
}

# create a storge blob & copy a file from local to remote storage
resource "azurerm_storage_blob" "sb" {
  name                   = "iis_installer.ps1"
  storage_account_name   = azurerm_storage_account.sa.name
  storage_container_name = azurerm_storage_container.sc2.name
  type                   = "Block"
  content_type           = "text/html"
  source                 = "././scripts/iis.ps1"
  #source                 = file("${path.module.sa}/script")
}

#------------ variables ------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "storage_name" { type = string }

variable "storage_loc" { type = string }

variable "account_tier" { type = string }

variable "account_kind" { type = string }

variable "access_tier" { type = string }

variable "account_replication_type" { type = string }

variable "sc4tfstate" { type = string }

variable "sc4scripts" { type = string }


#------------ output ------------#

output "o_sn_rg" { value = azurerm_resource_group.rg.id }

output "o_sn_rgname" { value = azurerm_resource_group.rg.name }

output "o_sn_id" { value = azurerm_storage_account.sa.id }

output "o_sa_name" { value = azurerm_storage_account.sa.name }

output "o_storage_endpoint" { value = azurerm_storage_account.sa.primary_blob_endpoint }

output "o_sb_name" { value = azurerm_storage_blob.sb.name }
