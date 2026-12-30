output "network_name" {
  description = "Private infrastructure network name."
  value       = libvirt_network.infrastructure.name
}

output "ipv4_network" {
  description = "Private IPv4 network."
  value       = var.ipv4_cidr
}

output "ipv6_network" {
  description = "Private IPv6 network."
  value       = var.ipv6_cidr
}

output "node_addresses" {
  description = "Planned private addresses for all nodes."

  value = {
    for key, node in local.nodes : key => {
      hostname = node.hostname
      ipv4     = node.ipv4_address
      ipv6     = node.ipv6_address
    }
  }
}
