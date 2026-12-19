terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

locals {
  vms = {
    k3s-control-01 = {
      vm_id     = 210
      ip        = "192.168.0.210/24"
      memory    = 3072
      disk_size = 30
    }
    k3s-worker-01 = {
      vm_id     = 215
      ip        = "192.168.0.215/24"
      memory    = 5120
      disk_size = 60
    }
    k3s-worker-02 = {
      vm_id     = 216
      ip        = "192.168.0.216/24"
      memory    = 5120
      disk_size = 60
    }
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  for_each = local.vms

  name      = each.key
  node_name = var.proxmox_node
  vm_id     = each.value.vm_id

  cpu {
    cores = 2
    type  = "host"
  }
  memory { dedicated = each.value.memory }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_download_file.debian.id
    interface    = "scsi0"
    file_format  = "raw"
    size         = each.value.disk_size
  }

  network_device { bridge = "vmbr0" }

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = var.gateway
      }
    }

    user_account {
      username = "silas"
      keys     = [var.ssh_public_key]
    }
  }
}