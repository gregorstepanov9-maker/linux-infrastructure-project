# ADR-001: Infrastructure Provider Selection

## Status

Accepted

## Context

The project requires four Linux virtual machines, private
networking, automated provisioning with Terraform and
configuration management with Ansible.

The school does not provide an AWS account. My computer
has 16 GB of RAM and supports AMD-V virtualization.

## Options considered

### AWS

AWS supports Terraform and provides suitable networking
and virtual machine services.

However, it requires an account and introduces potential
costs if usage exceeds available free allowances.

### Hetzner Cloud

Hetzner provides virtual servers and Terraform integration.

However, running four virtual machines would introduce
ongoing infrastructure costs.

### WSL2 with KVM and Libvirt

This option uses existing hardware without additional
cloud hosting costs. KVM acceleration and Libvirt access
have been verified.

The main disadvantages are limited local resources and
additional virtualization configuration.

## Decision

I chose WSL2 with KVM, QEMU and Libvirt.

Terraform will manage virtual machines, storage and
networking through the Libvirt provider. Ansible will
configure the Linux servers.

## Consequences

The infrastructure can be developed locally without
cloud hosting charges.

Available memory and disk space limit the size of the
virtual machines. Reproducing the environment requires
a compatible virtualization host.

I will reconsider this decision if local resources are
insufficient, networking requirements cannot be met,
or a suitable school-provided cloud account becomes
available.