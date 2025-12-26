resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_loc
}

resource "azurerm_public_ip" "rb4agwpip" {
  name                = var.agw_pip
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location
  allocation_method   = "static"
}

locals {
  frontend_port_name             = "${azurerm_virtual_network.vnet.name}-feport"
  frontend_ip_configuration_name = "${azurerm_virtual_network.vnet.name}-feip"

  backend_address_pool_name = "${azurerm_virtual_network.vnet.name}-beap"

  http_setting_name           = "${azurerm_virtual_network.vnet.name}-be-htst"
  listener_name               = "${azurerm_virtual_network.vnet.name}-httplstn"
  request_routing_rule_name   = "${azurerm_virtual_network.vnet.name}-rqrt"
  redirect_configuration_name = "${azurerm_virtual_network.vnet.name}-rdrcfg"
}

resource "azurerm_application_gateway" "agw" {
  name                = var.agw_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.res_location

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 2
  }

  gateway_ip_configuration {
    name      = "my-gateway-ip-configuration"
    subnet_id = var.agw_sn_id # module.vn.agwsnid
  }

  frontend_port {
    name = local.frontend_port_name
    port = 80
  }

  frontend_ip_configuration {
    name                 = local.frontend_ip_configuration_name
    public_ip_address_id = azurerm_public_ip.rb4agwpip.id
  }


  backend_address_pool {
    name = local.backend_address_pool_name
  }

  backend_http_settings {
    name                  = local.http_setting_name
    cookie_based_affinity = "Disabled"
    path                  = "/path1/"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 60
  }

  http_listener {
    name                           = local.listener_name
    frontend_ip_configuration_name = local.frontend_ip_configuration_name
    frontend_port_name             = local.frontend_port_name
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = local.request_routing_rule_name
    priority                   = 9
    rule_type                  = "Basic"
    http_listener_name         = local.listener_name
    backend_address_pool_name  = local.backend_address_pool_name
    backend_http_settings_name = local.http_setting_name
  }

}

#-------------- variables --------------#

variable "rg_name" { type = string }

variable "rg_loc" { type = string }

variable "res_location" { type = string }

variable "agw_pip" { type = string }

variable "agw_sn_id" { type = string }

variable "agw_name" { type = string }



/* Module call
#------------ application gateway #------------
  app-gw-pip = "agw-pip"
  app-gw-pip-loc = "eastus"

*/
