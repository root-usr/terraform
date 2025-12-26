resource "azurerm_virtual_network" "rb4vnet" {
  name                = var.vnet
  address_space       = ["10.0.0.0/16"]
  location            = var.resource_loc
  resource_group_name = azurerm_resource_group.rb4rg.name
}

resource "azurerm_subnet" "example" {
  name                 = var.subnet
  resource_group_name  = azurerm_resource_group.rb4rg.name
  virtual_network_name = azurerm_virtual_network.rb4vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}