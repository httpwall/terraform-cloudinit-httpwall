# HTTPWall for Terraform and OpenTofu: the cloud-init user data that installs the HTTPWall script on a new
# server (Debian, Ubuntu or the RHEL family) through get.httpwall.com, with an optional pinned version and
# configuration. Pass `user_data` to the server resource of any provider.
terraform {
  required_version = ">= 1.6"
}

variable "channel" {
  description = "Release channel: stable or beta (empty: the newest channel with a release, as the installer picks)."
  type        = string
  default     = ""
  validation {
    condition     = contains(["", "stable", "beta"], var.channel)
    error_message = "channel is stable, beta or empty."
  }
}

variable "release_version" {
  description = "A version to install and hold (empty: the newest of the channel)."
  type        = string
  default     = ""
  validation {
    condition     = var.release_version == "" || can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.release_version))
    error_message = "release_version looks like 1.2.3."
  }
}

variable "config" {
  description = "The whole httpwall.toml; empty keeps the file the package writes (no site, no port taken)."
  type        = string
  default     = ""
}

variable "installer_url" {
  description = "Where the installer is served."
  type        = string
  default     = "https://get.httpwall.com"
}

locals {
  args = join(" ", compact([
    var.channel == "" ? "" : "--channel ${var.channel}",
    var.release_version == "" ? "" : "--version ${var.release_version}",
  ]))
  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    installer_url = var.installer_url
    args          = local.args
    config        = var.config
  })
}

output "user_data" {
  description = "cloud-init user data for the server."
  value       = local.user_data
}
