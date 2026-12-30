locals {
  node_mac_addresses = {
    bastion = "52:54:00:30:00:10"
    app     = "52:54:00:30:00:20"
    db      = "52:54:00:30:00:30"
    logs    = "52:54:00:30:00:40"
  }

  ipv4_prefix = tonumber(split("/", var.ipv4_cidr)[1])
  ipv6_prefix = tonumber(split("/", var.ipv6_cidr)[1])

  cloud_init_network_config = {
    for key, node in local.nodes : key => templatefile(
      "${path.module}/templates/network-config.yaml.tftpl",
      {
        mac_address  = local.node_mac_addresses[key]
        ipv4_address = node.ipv4_address
        ipv6_address = node.ipv6_address
        ipv4_prefix  = local.ipv4_prefix
        ipv6_prefix  = local.ipv6_prefix
      }
    )
  }
}
