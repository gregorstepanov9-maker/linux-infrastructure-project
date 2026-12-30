variable "libvirt_uri" {
  description = "Connection URI for the Libvirt provider."
  type        = string
  default     = "qemu:///system"
}

variable "mgmt_cidr" {
  description = "IPv4 CIDR permitted to access the bastion SSH service."
  type        = string
  nullable    = false

  validation {
    condition = (
      can(cidrnetmask(var.mgmt_cidr)) &&
      !can(regex("/0+$", var.mgmt_cidr))
    )
    error_message = "Provide a valid IPv4 CIDR with a prefix between 1 and 32."
  }
}

variable "ssh_public_key_path" {
  description = "Path to the administrator's SSH public key."
  type        = string
  nullable    = false

  validation {
    condition = (
      endswith(var.ssh_public_key_path, ".pub") &&
      try(fileexists(pathexpand(var.ssh_public_key_path)), false)
    )
    error_message = "Provide an existing SSH public key file ending in .pub."
  }
}

variable "network_name" {
  description = "Name of the private infrastructure network."
  type        = string
  default     = "linux-infrastructure"
}

variable "ipv4_cidr" {
  description = "Private IPv4 network required by the project."
  type        = string
  default     = "10.30.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.ipv4_cidr))
    error_message = "The private IPv4 network must be a valid CIDR."
  }
}

variable "ipv6_cidr" {
  description = "Private IPv6 ULA network required by the project."
  type        = string
  default     = "fd30:30::/48"

  validation {
    condition = (
      can(cidrhost(var.ipv6_cidr, 1)) &&
      can(regex(":", var.ipv6_cidr))
    )
    error_message = "The private IPv6 network must be a valid IPv6 CIDR."
  }
}

variable "nodes" {
  description = "Configuration of the four infrastructure nodes."

  type = map(object({
    hostname    = string
    os          = string
    host_number = number
    memory      = number
    vcpu        = number
    disk_size   = number
  }))

  default = {
    bastion = {
      hostname    = "bastion-01"
      os          = "ubuntu"
      host_number = 10
      memory      = 1024
      vcpu        = 1
      disk_size   = 10
    }

    app = {
      hostname    = "app-01"
      os          = "ubuntu"
      host_number = 20
      memory      = 1536
      vcpu        = 2
      disk_size   = 15
    }

    db = {
      hostname    = "db-01"
      os          = "rocky"
      host_number = 30
      memory      = 2048
      vcpu        = 2
      disk_size   = 20
    }

    logs = {
      hostname    = "logs-01"
      os          = "ubuntu"
      host_number = 40
      memory      = 1536
      vcpu        = 2
      disk_size   = 20
    }
  }

  validation {
    condition = (
      toset(keys(var.nodes)) ==
      toset(["bastion", "app", "db", "logs"])
    )
    error_message = "The required node keys are bastion, app, db and logs."
  }

  validation {
    condition = alltrue([
      for node in values(var.nodes) :
      contains(["ubuntu", "rocky"], node.os)
    ])
    error_message = "Supported operating systems are ubuntu and rocky."
  }

  validation {
    condition = (
      length(distinct([
        for node in values(var.nodes) : node.host_number
      ])) == length(var.nodes)
    )
    error_message = "Each node must have a unique host number."
  }
}
variable "storage_pool_name" {
  description = "Name of the Libvirt storage pool."
  type        = string
  default     = "linux-infrastructure"
}

variable "storage_pool_path" {
  description = "Absolute directory path for virtual machine storage."
  type        = string
  default     = "/var/lib/libvirt/linux-infrastructure"

  validation {
    condition     = startswith(var.storage_pool_path, "/")
    error_message = "Storage pool path must be absolute."
  }
}

variable "ubuntu_image_url" {
  description = "Ubuntu Server 24.04 LTS AMD64 cloud image URL."
  type        = string
  default     = "https://cloud-images.ubuntu.com/releases/noble/release/ubuntu-24.04-server-cloudimg-amd64.img"
}

variable "rocky_image_url" {
  description = "Rocky Linux 9 GenericCloud x86_64 image URL."
  type        = string
  default     = "https://download.rockylinux.org/pub/rocky/9/images/x86_64/Rocky-9-GenericCloud-Base.latest.x86_64.qcow2"
}
