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

# #subnet creation and association with virtual network

# resource "azurerm_subnet" "subnet1" {
#   name                 = "subnet1"
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = [var.subnet_address_prefix[0]]
# }

# resource "azurerm_subnet" "subnet2" {
#   name                 = "subnet2"
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   virtual_network_name = azurerm_virtual_network.my_vnet.name
#   address_prefixes     = [var.subnet_address_prefix[1]]
#  }
# # public Ip creation
# resource "azurerm_public_ip" "my_ip" {
#   name                = var.ip_name
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = var.resource_location
#   allocation_method   = "Static"

# }
# # network interface creation and association with subnet and public ip
# resource "azurerm_network_interface" "my_nic" {
#   name                = var.nic_name
#   location            = var.resource_location
#   resource_group_name = azurerm_resource_group.my_rg.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.subnet1.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.my_ip.id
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
# resource "azurerm_subnet_network_security_group_association" "websubnet1" {
#   subnet_id                 = azurerm_subnet.subnet1.id
#   network_security_group_id = azurerm_network_security_group.my_sg.id
# }
# resource "azurerm_subnet_network_security_group_association" "websubnet2" {
#   subnet_id                 = azurerm_subnet.subnet2.id
#   network_security_group_id = azurerm_network_security_group.my_sg.id
# }
# # vm creation
# resource "azurerm_windows_virtual_machine" "terrafrom_vm" {
#   name                = var.vm_name
#   resource_group_name = azurerm_resource_group.my_rg.name
#   location            = var.resource_location
#   size                = "Standard_B4as_v2"
#   admin_username      =  var.admin_username
#   admin_password      = var.admin_password
#     network_interface_ids = [
#     azurerm_network_interface.my_nic.id,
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

# # create azure managed disk

# resource "azurerm_managed_disk" "mydatadisk" {
#   name                 = var.datadisk_name
#   location             = var.resource_location
#   resource_group_name  = azurerm_resource_group.my_rg.name
#   storage_account_type = "Standard_LRS"
#   create_option        = "Empty"
#   disk_size_gb         = "1"

# }

# #data disk attachment to VM
# resource "azurerm_virtual_machine_data_disk_attachment" "vm_data_disk_attach" {
#   managed_disk_id    = azurerm_managed_disk.mydatadisk.id
#   virtual_machine_id = azurerm_windows_virtual_machine.terrafrom_vm.id
#   lun                = "10"
#   caching            = "ReadWrite"
# }