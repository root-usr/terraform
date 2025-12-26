# ------------------------ Resource Group ------------------------ #
module "infra" {
  source               = "./module/"
  rgname               = "myapps"
  rglocation           = "East Us"
  vnet                 = "network7"
  address_space        = ["10.0.0.0/16"]
  res_location         = "East Us"
  subnet               = "VMs"
  address_prefixes     = ["10.0.2.0/24"]
  vm_name              = "labsrv-win-eus"
  publisher            = "MicrosoftWindowsServer"
  offer                = "WindowsServer"
  sku                  = "2016-Datacenter"
  versn                = "latest"
  size                 = "Standard_B2ms"
  storage_account_type = "Standard_LRS"
  admin_user           = "lab-admin"
  admin_password       = "P@ssw0rd1234!" # Make sure to store this securely in production
  kv_name              = "keyring"
  sku_name             = "standard"
  rdp_port             = 3389
  ssh_port             = 22
  nsg_name             = "net_cntl"
}
