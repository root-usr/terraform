
# ------------------------ resource group ------------------------ #

variable "resource_loc" {
  type = string
}

# ------------------------ Virtual Network ------------------------ #

variable "vnet" {
  type = string
}

variable "subnet" {
  type = string
}


# ------------------------ Virtual Machine ------------------------ #
variable "vm_name" {
  type = string
}

variable "publisher" {
  type        = string
  description = "The publisher of the Azure image (e.g., MicrosoftWindowsServer)"
}

variable "offer" {
  type        = string
  description = "The offer of the Azure image (e.g., WindowsServer)"
}

variable "sku" {
  type        = string
  description = "The SKU of the Azure image (e.g., 2016-Datacenter)"
}

variable "versn" {
  type        = string
  description = "The version of the Azure image (e.g., latest)"
}

variable "size" {
  type        = string
  description = "The size of the virtual machine (e.g., Standard_DS1_v2)"
}

variable "storage_account_type" {
  type        = string
  description = "The type of storage account for the OS disk (e.g., Standard_LRS, Premium_LRS)"
}

# ------------------------ VM Credentials  ------------------------ #

variable "admin_user" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

