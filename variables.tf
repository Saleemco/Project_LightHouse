variable "project_name" {
  description = "The name of the project."
  type        = string
  default     = "lighthouse"
}

variable "location" {
  description = "The Azure region where resources will be deployed."
  type        = string
  default     = "southafricanorth"
}


variable "vm_size" {
  description = "The size and compute capacity of the virtual machine."
  type        = string
  default     = "Standard_D2als_v7"
}
variable "admin_username" {
  description = "The username for the admin account."
  type        = string
  default     = "azureuser"
}

variable "ssh_source_ip" {
  description = "The public IP address allowed to connect to the VM through SSH. Must use /32 CIDR notation."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_source_ip)) && endswith(var.ssh_source_ip, "/32")
    error_message = "The SSH source IP must be a valid IPv4 address ending in /32."
  }
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key used to authenticate to the Linux VM."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

