/*

Random Provider
The "random" provider allows the use of randomness within Terraform configurations. 
This is a logical provider, which means that it works entirely within Terraform's logic, and doesn't interact with any other services.

The resource random_bytes generates random bytes that are intended to be used as a secret, or key. 
Use this in preference to random_id when the output is considered sensitive, and should not be displayed in the CLI.
Example Usage

#-------------------- random_bytes (Resource) --------------------#

*/
resource "random_bytes" "jwt_secret" {
  length = 64
}

resource "azurerm_key_vault_secret" "jwt_secret" {
  key_vault_id = "some-azure-key-vault-id"
  name         = "JwtSecret"
  value        = resource.random_bytes.jwt_secret.base64
}

#--------------------------------------------------------------#

