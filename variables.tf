variable "resource_group_name" {
  description = "The name of the resource group to create."
  type        = string
} 
variable "resource_location" {
  description = "The location where the resources will be created."
  type        = string
  default     = "centralindia"
  sensitive = true 
}
variable "virtual_network" {
  description = "The configuration for the virtual network."
  type = object({
    name = string
    address_space = list(string)
  })
}
variable "nic_name" {
  description = "The name of the network interface."
  type        = string
}
variable "ip_name" {
  description = "The name of the public IP address."
  type        = string
}
variable "security_grp_name" {
  description = "The name of the network security group."
  type        = string
}
variable "vm_name" {
  description = "The name of the virtual machine."
  type        = string
}
variable "subnet_address_prefix" {
  description = "List of address prefixes for subnets."
  type        = list(string)
}
variable "admin_username" {
  description = "The username for the administrator account."
  type        = string
}
variable "admin_password" {
  description = "The password for the administrator account."
  type        = string
  sensitive   = true
}
variable "datadisk_name" { 
  description = "The name of the data disk."
  type        = string
  
}
variable "count_number" {
  description = "Number of instances to create."
  type        = number
}
# Variable for subnet information using cidr_block
variable "subnet_info" {
  description = "Map of subnet information."
  type = map(object({
  cidr_block = string
  }))
}
variable "tenant_id" {
  description = "The tenant ID for the Azure Active Directory."
  type        = string
  sensitive = true
}
variable "key_vault_name" {
  description = "The name of the key vault."
  type        = string
}