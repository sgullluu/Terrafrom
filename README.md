# Terraform Azure Infrastructure

This repository deploys Azure resources using Terraform.
It creates an Azure resource group, virtual network, subnets, public IP addresses, network interfaces, and a network security group.

## What this project creates

- `azurerm_resource_group.my_rg`
  - Azure resource group for all deployed resources.
- `azurerm_virtual_network.my_vnet`
  - Azure virtual network with an address space defined in variables.
- `azurerm_subnet.my_subnet`
  - One subnet per entry in `var.subnet_info` using `for_each`.
- `azurerm_public_ip.my_ip`
  - One public IP resource per `var.count_number` using `count`.
- `azurerm_network_interface.my_nic`
  - One network interface per `var.count_number`.
  - Each NIC attaches to the `websubnet` subnet and a public IP.
- `azurerm_network_security_group.my_sg`
  - A network security group with an inbound rule allowing TCP port 3389.
- `azurerm_subnet_network_security_group_association.subnetassociation`
  - Associates every subnet in `azurerm_subnet.my_subnet` with the network security group.

> Note: The VM and managed disk resources in `main.tf` are commented out and not deployed by default.

## Files in this workspace

- `main.tf` — core Azure resources and subnet/NSG association.
- `provider.tf` — provider configuration for Azure.
- `variables.tf` — all input variable declarations.
- `terraform.tfvars` — example values used for this deployment.
- `locals.tf` — local values and computed values if used.
- `README.md` — project documentation.

## Important variable values

The following variables are set in `terraform.tfvars`:

- `resource_group_name`: `terrrform_rg2`
- `resource_location`: `centralindia`
- `virtual_network.name`: `myVnet`
- `virtual_network.address_space`: `["10.0.0.0/16"]`
- `subnet_info`: map with `websubnet` and `dbsubnet`
- `count_number`: `2`
- `security_grp_name`: `myNSG`

## How to use

1. Open a terminal in this folder.
2. Run:
   ```powershell
   terraform init
   terraform fmt
   terraform validate
   terraform plan
   terraform apply
   ```
3. Confirm the changes when prompted.

## Terraform commands

- `terraform init` — initialize the workspace and download providers.
- `terraform validate` — validate the Terraform files.
- `terraform fmt` — format Terraform code.
- `terraform plan` — preview infrastructure changes.
- `terraform apply` — create or update resources.
- `terraform destroy` — remove all deployed resources.

## Security and best practices

- Do not commit real credentials or secret values to source control.
- The `provider.tf` file currently contains Azure credentials; remove or replace them with a secure auth method before sharing this repository.
- Consider using environment variables, Azure CLI login, or a separate backend for sensitive values.
- Keep `terraform.tfvars` out of version control if it contains secrets.

## Notes

- `for_each` is used to create one subnet resource per item in `var.subnet_info`.
- `count` is used to create multiple public IP and NIC resources.
- The subnet-to-NSG association loops over all subnets and attaches the same NSG to each subnet.
