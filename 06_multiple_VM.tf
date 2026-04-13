# #Using Variables and terraform.tfvars file.

# resource "azurerm_resource_group" "my_rg" {
#   name     = var.resource_group_name #Using variable for resource group name
#   location = var.resource_location
# }
# # Virtual Network creation
# resource "azurerm_virtual_network" "my_vnet" {
#   name                = var.virtual_network.name
#   location            = var.resource_location
#   resource_group_name = azurerm_resource_group.my_rg.name
#   address_space       = var.virtual_network.address_space

# }



# # using for_each with object variable for subnet creation and association with virtual network
# resource "azurerm_subnet" "my_subnet" {
#   for_each = var.subnet_info

#   name                 = each.key
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = [each.value.cidr_block]
# }

# # public Ip creation
# resource "azurerm_public_ip" "my_ip" {
#   count = var.count_number
#   name                = "myPublicIP-${count.index + 1}"
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = var.resource_location
#   allocation_method   = "Static"

# }
# # network interface creation and association with subnet and public ip
# resource "azurerm_network_interface" "my_nic" {
#   count= var.count_number
#   name                = "nic-${count.index + 1}"
#   location            = var.resource_location
#   resource_group_name = azurerm_resource_group.my_rg.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.my_subnet["websubnet"].id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.my_ip[count.index].id
#   }
# }
# #security group creation
# resource "azurerm_network_security_group" "my_sg" {
#   name                = var.security_grp_name
#   location            = var.resource_location
#   resource_group_name = azurerm_resource_group.my_rg.name

#   security_rule {
#     name                       = "security_rule_1"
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
# # subnet and security group association
# resource "azurerm_subnet_network_security_group_association" "subnetassociation" {
#   for_each = azurerm_subnet.my_subnet
#   subnet_id                 = azurerm_subnet.my_subnet[each.key].id
#   network_security_group_id = azurerm_network_security_group.my_sg.id
# }

# # vm creation
# resource "azurerm_windows_virtual_machine" "terrafrom_vm" {
#   count = var.count_number
#   name                = "${var.vm_name}-${count.index + 1}"
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = var.resource_location
#   size                = "Standard_B4as_v2"
#   admin_username      =  var.admin_username
#   admin_password      = var.admin_password
#     network_interface_ids = [
#     azurerm_network_interface.my_nic[count.index].id,
#   ]

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "MicrosoftWindowsServer"
#     offer     = "WindowsServer"
#     sku       = "2025-datacenter-g2"
#     version   = "latest"
#   }
# }