provider "libvirt" {
  uri = var.libvirt_uri
}

module "node" {
  source   = "./modules/node"
  for_each = local.nodes

  hostname     = each.value.hostname
  os           = each.value.os
  memory       = each.value.memory
  vcpu         = each.value.vcpu
  disk_size    = each.value.disk_size
  ipv4_address = each.value.ipv4_address
  ipv6_address = each.value.ipv6_address

  network_name    = libvirt_network.infrastructure.name
  storage_pool    = libvirt_pool.infrastructure.name
  base_image_path = libvirt_volume.base[each.value.os].path
}
