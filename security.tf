
data "azurerm_key_vault" "my_kv" {
  name                = "my-key-vault02"
  resource_group_name = "billing"
}

#key valult creation

# resource "azurerm_key_vault" "my_kv" {
#   name                        = var.key_vault_name
#   location                    = var.resource_location
#   resource_group_name         = azurerm_resource_group.my_rg.name
#   tenant_id                   = var.tenant_id
#   sku_name                    = "standard"
#   soft_delete_retention_days  = 7
# }

#upload key value to key vault
# resource "azurerm_key_vault_secret" "my_secret_sg" {
#     name         = "vmpassword"
#     value        = ""
#     key_vault_id = data.azurerm_key_vault.my_kv.id
#     }

# # Upload Azure credentials to Key Vault
# resource "azurerm_key_vault_secret" "client_id" {
#   name         = "client-id"
#   value        = ""
#   key_vault_id = data.azurerm_key_vault.my_kv.id
# }

# resource "azurerm_key_vault_secret" "client_secret" {
#   name         = "client-secret"
#   value        = ""
#   key_vault_id = data.azurerm_key_vault.my_kv.id
# }

# resource "azurerm_key_vault_secret" "tenant_id" {
#   name         = "tenant-id"
#   value        = ""
#   key_vault_id = data.azurerm_key_vault.my_kv.id
# }

# resource "azurerm_key_vault_secret" "subscription_id" {
#   name         = "subscription-id"
#   value        = ""
#   key_vault_id = data.azurerm_key_vault.my_kv.id
# }