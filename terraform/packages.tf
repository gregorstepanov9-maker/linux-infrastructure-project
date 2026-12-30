locals {
  rocky_repository = "https://download.rockylinux.org/pub/rocky/9/BaseOS/x86_64/os/Packages"

  rocky_packages = {
    libnftnl = {
      filename      = "libnftnl-1.2.6-4.el9_4.x86_64.rpm"
      directory     = "l"
      sha256        = "53eb14c0ee34f68341db9a096520b4f86b554a109a28f1c9154b07331d8ce3c0"
      base64_sha256 = "e256ac133595147581957e4ea0e13964200577eaa3d26a09e2bbc2eb029960a7"
    }

    nftables = {
      filename      = "nftables-1.0.9-9.el9_8.x86_64.rpm"
      directory     = "n"
      sha256        = "a09d489f6e6f3a4c7724377264b04245476f1f12132632b995bb765f2d104e99"
      base64_sha256 = "1ef4fd65e1956ab12082269f90efafac8d9f7f1f38faf371a9a349b4bcdce814"
    }
  }
}

data "http" "rocky_packages" {
  for_each = local.rocky_packages

  url = "${local.rocky_repository}/${each.value.directory}/${each.value.filename}"

  request_timeout_ms = 30000

  lifecycle {
    postcondition {
      condition     = self.status_code == 200
      error_message = "Failed to download ${each.value.filename}."
    }

    postcondition {
      condition     = sha256(self.response_body_base64) == each.value.base64_sha256
      error_message = "Checksum verification failed for ${each.value.filename}."
    }
  }
}
