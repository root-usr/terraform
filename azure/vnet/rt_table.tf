#------------ resource groups ------------#
resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_loc
}

resource "azurerm_route_table" "rb4rtab" {
  name                = var.rtab_name
  location            = var.res_location
  resource_group_name = data.azurerm_resource_group.rg
}

resource "azurerm_route" "rb4rt" {
  resource_group_name    = azurerm_resource_group.rg.name
  route_table_name       = azurerm_route_table.rb4rtab.name
  name                   = var.rt_name
  address_prefix         = var.rt_01_add_prfx
  next_hop_type          = var.rt_01_nxthop
  next_hop_in_ip_address = var.rt_01_nxthop_ip
}


#------------ variables ------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "rtab_name" { type = string }

variable "rt_name" { type = string }

# variable "rt_loc" { type = string }

variable "rt_01_add_prfx" { type = string }

variable "rt_01_nxthop" { type = string }

variable "rt_01_nxthop_ip" { type = string }

