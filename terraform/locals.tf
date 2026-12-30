locals {
  nodes = {
    for key, node in var.nodes : key => merge(node, {
      ipv4_address = cidrhost(
        var.ipv4_cidr,
        node.host_number
      )

      ipv6_address = cidrhost(
        var.ipv6_cidr,
        parseint(tostring(node.host_number), 16)
      )
    })
  }
}
