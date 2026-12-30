locals {
  firewall_variables = {
    mgmt_cidr = var.mgmt_cidr

    bastion_ipv4 = local.nodes.bastion.ipv4_address
    bastion_ipv6 = local.nodes.bastion.ipv6_address

    app_ipv4 = local.nodes.app.ipv4_address
    app_ipv6 = local.nodes.app.ipv6_address

    db_ipv4 = local.nodes.db.ipv4_address
    db_ipv6 = local.nodes.db.ipv6_address

    logs_ipv4 = local.nodes.logs.ipv4_address
    logs_ipv6 = local.nodes.logs.ipv6_address
  }

  firewall_rules = {
    for role, node in local.nodes : role => templatefile(
      "${path.module}/templates/nftables-${role}.conf.tftpl",
      local.firewall_variables
    )
  }
}
