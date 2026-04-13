# resource "azurerm_resource_group" "my_rg" {
#   name     = "simple-resource-group"
#   location = "East US"
# }
# #count example for creating multiple storage accounts with unique names

# resource "azurerm_storage_account" "my_storage_account" {
#   # count = 1
#   # name                     = "${count.index}abc123xyz456efg"
#   name                     = "1abc123xyz456efg"
#   resource_group_name      = azurerm_resource_group.my_rg.name
#   location                 = azurerm_resource_group.my_rg.location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
  
# }

# #for_each example for creating multiple storage containers 
# resource "azurerm_storage_container" "my_container" {
#   for_each = toset([ "data", "web" ])
#   name                  = each.key
#   storage_account_id    = azurerm_storage_account.my_storage_account.id

# }


# resource "azurerm_storage_blob" "my_blob" {
# # for_each used as map.
#   for_each = tomap(
#     {
#       "script1" = "01_local_main.tf"
#       "script2" = "02_variable_main.tf"
#     }
#   )
#   name                   = "${each.key}.tf"
#   storage_account_name   = azurerm_storage_account.my_storage_account.name
#   storage_container_name = azurerm_storage_container.my_container["web"].name
#   type                   = "Block"
#   source                 = each.value
#   depends_on = [ azurerm_storage_account.my_storage_account, azurerm_storage_container.my_container ]
# }