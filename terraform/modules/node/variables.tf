variable "hostname" {
  description = "Hostname of the virtual machine."
  type        = string
}

variable "os" {
  description = "Operating system family."
  type        = string
}

variable "memory" {
  description = "Virtual machine memory in MiB."
  type        = number
}

variable "vcpu" {
  description = "Number of virtual CPUs."
  type        = number
}

variable "disk_size" {
  description = "Virtual disk capacity in GiB."
  type        = number

  validation {
    condition     = var.disk_size >= 10
    error_message = "Disk capacity must be at least 10 GiB."
  }
}

variable "storage_pool" {
  description = "Libvirt storage pool name."
  type        = string
}

variable "base_image_path" {
  description = "Path to the operating system base image."
  type        = string
}

variable "network_name" {
  description = "Private Libvirt network name."
  type        = string
}

variable "ipv4_address" {
  description = "Static private IPv4 address."
  type        = string
}

variable "ipv6_address" {
  description = "Static private IPv6 address."
  type        = string
}
