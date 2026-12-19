variable "proxmox_endpoint" {
  type        = string
  description = "Proxmox API URL"
}

variable "proxmox_api_token" {
  type        = string
  sensitive   = true
  description = "Token to use the PROXMOX API"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public Key that gets used to access the VMs"
}

variable "proxmox_node" {
  type        = string
  description = "Name of the Proxmox Node (pve01)"
}

variable "gateway" {
  type        = string
  description = "Gateway IP Address"
}