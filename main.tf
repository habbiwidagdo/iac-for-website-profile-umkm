resource "proxmox_lxc" "production_host" {
    target_node   = var.proxmox_node_name
    vmid          = 110
    hostname      = "production-host"
    ostemplate    = var.debian_template_id
    password      = var.container_root_password
    ssh_public_keys = var.ssh_public_key
    cores         = 2
    memory        = 2048
    swap          = 512

    features {
        nesting = true
        # keyctl  = true
    }

    network {
        name   = "eth0"
        bridge = "vmbr0"
        ip     = var.production_ip
        gw     = var.gateway_ip
    }

    // Terraform will crash without rootfs defined
    rootfs {
        storage = "local-lvm"
        size    = "8G"
    }

    unprivileged  = true
    onboot        = true
    start         = true
}

resource "proxmox_lxc" "gitlab_runner_host" {
    target_node   = var.proxmox_node_name
    vmid          = 111
    hostname      = "gitlab-runner-host"
    ostemplate    = var.debian_template_id
    password      = var.container_root_password
    ssh_public_keys = var.ssh_public_key
    cores         = 2
    memory        = 2048
    swap          = 512

    features {
        nesting = true
        # keyctl  = true
    }

    network {
        name   = "eth0"
        bridge = "vmbr0"
        ip     = var.runner_ip
        gw     = var.gateway_ip
    }

    // Terraform will crash without rootfs defined
    rootfs {
        storage = "local-lvm"
        size    = "8G"
    }

    unprivileged  = true
    onboot        = true
    start         = true
}