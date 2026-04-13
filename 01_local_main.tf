# # Using Local values to define reusable variables for resource names and configurations
# #depends on is used to show the dependencies between resources, ensuring that the resources are created in the correct order based on their relationships. In this case, the storage account depends on the resource group, so it will be created after the resource group is successfully provisioned. This helps to avoid issues where a resource is attempted to be created before its dependencies are ready, which can lead to errors during deployment.
# # Resource Group

# resource "azurerm_resource_group" "my_rg" {
#   name     = local.resource_grp_name
#   location = local.resource_location
# }
# #Virtual Network
# resource "azurerm_virtual_network" "my_vnet" {
#   name                = local.virtual_network.name
#   location            = local.resource_location
#   resource_group_name = azurerm_resource_group.my_rg.name  # also use to show dependencies between resources
#   address_space       = local.virtual_network.address_space

# # Declare subnets within the virtual network  
#   subnet {
#     name             = "subnet0"
#     address_prefixes = [local.subnet_address_prefix[0]]
#   }


#   subnet {
#     name             = "subnet1"
#     address_prefixes = [local.subnet_address_prefix[1]]
    
#   }

# }
# # Declaring Subnet outside virtual network block
# resource "azurerm_subnet" "subnet2" {
#   name                 = "subnet2"
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = [local.subnet_address_prefix[2]]
# }

# resource "azurerm_subnet" "subnet3" {
#   name                 = "subnet3"
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = [local.subnet_address_prefix[3]]
#  }

# Using Subnet map in local 
# resource "azurerm_subnet" "subnet1" {
#   name                 = local.subnet[0].name
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = local.subnet[0].address_prefixes
#  }

# #public Ip
# resource "azurerm_public_ip" "my_ip" {
#   name                = local.ip_name
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = azurerm_resource_group.my_rg.location
#   allocation_method   = "Static"

# }
# #Nic
# resource "azurerm_network_interface" "my_nic" {
#   name                = local.nic_name
#   location            = azurerm_resource_group.my_rg.location
#   resource_group_name = azurerm_resource_group.my_rg.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.subnet2.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.my_ip.id
#   }
# }
# #security group
# resource "azurerm_network_security_group" "my_sg" {
#   name                = local.security_grp_name
#   location            = azurerm_resource_group.my_rg.location
#   resource_group_name = azurerm_resource_group.my_rg.name

#   security_rule {
#     name                       = "test123"
#     priority                   = 100
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "3389"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }

# }
# resource "azurerm_subnet_network_security_group_association" "websubnet1" {
#   subnet_id                 = azurerm_subnet.subnet2.id
#   network_security_group_id = azurerm_network_security_group.my_sg.id
# }
# resource "azurerm_subnet_network_security_group_association" "websubnet2" {
#   subnet_id                 = azurerm_subnet.subnet3.id
#   network_security_group_id = azurerm_network_security_group.my_sg.id
# }

# resource "azurerm_windows_virtual_machine" "terrafrom_vm" {
#   name                = local.vm_name
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = local.resource_location
#   size                = "Standard_B4as_v2
#   admin_username      = "adminuser"
#   admin_password      = "P@$$w0rd1234!"
#   network_interface_ids = [
#     azurerm_network_interface.my_nic.id,
#   ]

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "MicrosoftWindowsServer"
#     offer     = "WindowsServer"
#     sku       = "2025-datacenter-g2
#     version   = "latest"
#   }
# }

# output to show the value of the network interface ID
# output "test" {
# value = azurerm_network_interface.my_nic.id  
# }

# resource group 2 where hardcoding values instead of using local variables to show the difference in code readability and maintainability
# resource "azurerm_resource_group" "my_rg_2" {
#   name     = "simple-resource-group"
#   location = "East US"
# }
# resource "azurerm_storage_account" "my_storage_account" {
#   name                     = "abc123xyz456efg"
#   resource_group_name      = "simple-resource-group"
#   location                 = "East US"
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
#   # to show the dependency between resources, ensuring that the storage account is created after the resource group
#   depends_on = [ azurerm_resource_group.my_rg ] 
# }
# # Storage account container creation
# resource "azurerm_storage_container" "my_container" {
#   name                  = "content"
#   storage_account_id    = azurerm_storage_account.my_storage_account.id  # it can use to show the dependency between resources, ensuring that the storage container is created after the storage account
#   container_access_type = "private"
# }
# # Storage blob creation
# resource "azurerm_storage_blob" "my_blob" {
#   name                   = "main.tf"
#   storage_account_name   = azurerm_storage_account.my_storage_account.name
#   storage_container_name = azurerm_storage_container.my_container.name
#   type                   = "Block"
#   source                 = "main.tf"
# }