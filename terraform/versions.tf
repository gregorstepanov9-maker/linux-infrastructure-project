terraform {
  required_version = ">= 1.7.0"

  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "~> 0.9.9"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.5"
    }
  }
}
