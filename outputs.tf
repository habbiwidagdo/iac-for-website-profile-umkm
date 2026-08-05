output "production_container_info" {
  value = {
    id       = proxmox_lxc.production_host.vmid
    hostname = proxmox_lxc.production_host.hostname
    ip       = var.production_ip
  }
  description = "Informasi LXC Container Production Host"
}

output "gitlab_runner_container_info" {
  value = {
    id       = proxmox_lxc.gitlab_runner_host.vmid
    hostname = proxmox_lxc.gitlab_runner_host.hostname
    ip       = var.runner_ip
  }
  description = "Informasi LXC Container GitLab Runner Host"
}