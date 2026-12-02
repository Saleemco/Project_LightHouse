locals {
  resource_group_name = "${var.project_name}-rg"
  vnet_name           = "${var.project_name}-vnet"
  subnet_name         = "web-subnet"
  nsg_name            = "web-nsg"
  public_ip_name      = "${var.project_name}-public-ip"
  nic_name            = "${var.project_name}-nic"
  vm_name             = "${var.project_name}-vm"

  vnet_address_space    = "10.0.0.0/16"
  subnet_address_prefix = "10.0.1.0/24"

  common_tags = {
    project     = var.project_name
    environment = "dev"
    managed_by  = "terraform"
  }
}