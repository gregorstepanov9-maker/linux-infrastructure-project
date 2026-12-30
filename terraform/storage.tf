resource "libvirt_pool" "infrastructure" {
  name = var.storage_pool_name
  type = "dir"

  target = {
    path = var.storage_pool_path
  }
}
