locals {
  base_images = {
    ubuntu = {
      name = "ubuntu-24.04-base.qcow2"
      url  = var.ubuntu_image_url
    }

    rocky = {
      name = "rocky-9-base.qcow2"
      url  = var.rocky_image_url
    }
  }
}

resource "libvirt_volume" "base" {
  for_each = local.base_images

  name = each.value.name
  pool = libvirt_pool.infrastructure.name

  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = each.value.url
    }
  }
}
