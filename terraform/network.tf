resource "libvirt_network" "infrastructure" {
  name      = var.network_name
  autostart = true

  ips = [
    {
      family  = "ipv4"
      address = cidrhost(var.ipv4_cidr, 1)
      netmask = cidrnetmask(var.ipv4_cidr)
    },
    {
      family  = "ipv6"
      address = cidrhost(var.ipv6_cidr, 1)
      prefix  = tonumber(split("/", var.ipv6_cidr)[1])
    }
  ]
}
