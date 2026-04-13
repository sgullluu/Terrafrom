# #Using Variables and terraform.tfvars file.

# resource "azurerm_resource_group" "my_rg" {
#   name     = var.resource_group_name #Using variable for resource group name
#   location = var.resource_location
# }
# resource "azurerm_key_vault" "my_kv" {
#   name                        = var.key_vault_name
#   location                    = var.resource_location
#   resource_group_name         = azurerm_resource_group.my_rg.name
#   tenant_id                   = var.tenant_id
#   sku_name                    = "standard"
#   soft_delete_retention_days  = 7
# }
