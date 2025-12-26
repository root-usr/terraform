resource "tls_private_key" "ssh" {
  algorithm = "RSA"
  rsa_bits  = 2048
}


/* # below local_file block will save ssh key pair to file specified in "filename", this is not security best practice
resource "local_file" "ssh-public" {
  content  = tls_private_key.ssh.public_key_openssh
  filename = "${path.module}/ssh-keys/id_rsa.pub"
}

resource "local_file" "ssh-private" {
  content  = trimspace(tls_private_key.ssh.private_key_pem)
  filename = "${path.module}/ssh-keys/id_rsa"
}
*/

resource "azurerm_key_vault_secret" "ssh_pub" {
  key_vault_id = var.vaultid
  name         = "ssh-public-key"
  value        = tls_private_key.ssh.public_key_openssh
}

resource "azurerm_key_vault_secret" "ssh_pvt" {
  key_vault_id = var.vaultid
  name         = "ssh-private-key"
  value        = tls_private_key.ssh.private_key_pem
}


#------------ variables ------------#

variable "vaultid" { type = string }

output "o_pvt_key" {
  value     = tls_private_key.ssh.public_key_openssh
  sensitive = true
}





# keys will be moved to key vault secrets with the above block


/* Error while the keys were not yet store locally even though available in key vault

╷
│ Error: creating Linux Virtual Machine (Subscription: "6d2427b8-5d7b-434f-8c3a-868564e9e9c8"
│ Resource Group Name: "L-A-B"
│ Virtual Machine Name: "L-A-B-Ubuntu-22"): performing CreateOrUpdate: unexpected status 400 (400 Bad Request) with error: 
InvalidParameter: The value of parameter linuxConfiguration.ssh.publicKeys.path is invalid.
│
│   with module.resources.azurerm_linux_virtual_machine.vm,
│   on modules\linuxVM.tf line 26, in resource "azurerm_linux_virtual_machine" "vm":
│   26: resource "azurerm_linux_virtual_machine" "vm" {
│     

*/


/*

Since a private key is a logical resource that lives only in the Terraform state, it will persist until it is explicitly destroyed by the user.

In order to force the generation of a new key within an existing state, the private key instance can be "tainted":

$ terraform taint tls_private_key.example

A new key will then be generated on the next terraform apply.
*/
