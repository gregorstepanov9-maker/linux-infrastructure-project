output "hostname" {
  description = "Virtual machine hostname."
  value       = var.hostname
}

output "disk_path" {
  description = "Path to the virtual machine disk."
  value       = libvirt_volume.disk.path
}

output "ipv4_address" {
  description = "Private IPv4 address."
  value       = var.ipv4_address
}

output "ipv6_address" {
  description = "Private IPv6 address."
  value       = var.ipv6_address
}
