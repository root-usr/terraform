# custom scripts exentions is specific to Windows vm only

resource "azurerm_virtual_machine_extension" "rb4vmext" {
  name                 = azurerm_windows_virtual_machine.win-vm.name
  virtual_machine_id   = azurerm_windows_virtual_machine.win-vm.id
  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.0"

  depends_on = [var.sb4scriptfile]

  settings = <<SETTINGS
 {
    "fileUris": []
  "commandToExecute": "powershell -ExecutionPolicy Unrestricted -file iis_installer.ps1"
  "commandToExecute": "hostname && uptime"
 }
SETTINGS


  tags = {
    environment = "dev"
  }
}


#------------ variables ------------#

variable "sb4scriptfile" { type = string }

