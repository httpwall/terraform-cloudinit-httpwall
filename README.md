# HTTPWall for Terraform and OpenTofu

A module that gives the cloud-init user data to install the HTTPWall script on a new server (Debian, Ubuntu or
the RHEL family) through get.httpwall.com. Pass `user_data` to the server resource of any provider.

```hcl
module "httpwall" {
  source          = "git::https://github.com/httpwall/terraform-cloudinit-httpwall.git?ref=v0.1.0"
  release_version = "0.1.0"   # empty: the newest of the channel
  config          = file("${path.module}/httpwall.toml")
}

resource "hcloud_server" "web" {
  # ...
  user_data = module.httpwall.user_data
}
```

Inputs: `channel` (stable or beta; empty: the newest channel with a release), `release_version`, `config` (the
whole httpwall.toml, checked with `httpwall config check` before it is used), `installer_url`.

The module is MIT licensed; the script it installs is freeware under its EULA.
