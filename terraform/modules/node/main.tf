terraform {
  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = ">= 0.9.9"
    }
  }
}

resource "libvirt_volume" "disk" {
  name     = "${var.hostname}.qcow2"
  pool     = var.storage_pool
  capacity = var.disk_size * 1024 * 1024 * 1024

  target = {
    format = {
      type = "qcow2"
    }
  }

  backing_store = {
    path = var.base_image_path

    format = {
      type = "qcow2"
    }
  }
}
