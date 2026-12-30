locals {
  ssh_public_key = trimspace(
    file(pathexpand(var.ssh_public_key_path))
  )

  rocky_bootstrap_packages = [
    for key, pkg in local.rocky_packages : {
      filename = pkg.filename
      sha256   = pkg.sha256
      content  = data.http.rocky_packages[key].response_body_base64
    }
  ]

  cloud_init_user_data = {
    for key, node in local.nodes : key => templatefile(
      "${path.module}/templates/cloud-init.yaml.tftpl",
      {
        hostname       = node.hostname
        os             = node.os
        ssh_public_key = local.ssh_public_key
        firewall_rules = local.firewall_rules[key]

        packages = (
          node.os == "rocky"
          ? local.rocky_bootstrap_packages
          : []
        )
      }
    )
  }
}
