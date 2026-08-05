# VARIABEL KREDENSIAL & PROXMOX API
variable "proxmox_endpoint" {
  type        = string
  description = "URL Endpoint API Proxmox VE"
}

variable "proxmox_api_token_id" {
  type        = string
  description = "API Token ID Proxmox"
  sensitive   = true
}

variable "proxmox_api_token_secret" {
  type        = string
  description = "API Token Secret UUID Proxmox"
  sensitive   = true
}

variable "proxmox_tls_insecure" {
  type        = bool
  default     = true
  description = "Abaikan verifikasi SSL jika menggunakan Self-Signed Certificate"
}

variable "proxmox_node_name" {
  type        = string
  default     = "cloud1"
  description = "Nama Node cloud1 di Proxmox VE"
}

variable "proxmox_datastore_id" {
  type        = string
  default     = "local-lvm"
  description = "ID Storage Proxmox untuk disk container (contoh: local-lvm)"
}

variable "debian_template_id" {
  type        = string
  description = "Path File Template LXC Debian 12 di Proxmox"
}


# VARIABEL AKSES & KEAMANAN CONTAINER
variable "ssh_public_key" {
  type        = string
  description = "SSH Public Key lokal Anda untuk login ke container"
}

variable "container_root_password" {
  type        = string
  description = "Password root untuk LXC container"
  sensitive   = true
}


# VARIABEL JARINGAN LOKAL
variable "production_ip" {
  type        = string
  description = "IP CIDR untuk CT Production"
}

variable "runner_ip" {
  type        = string
  description = "IP CIDR untuk CT GitLab Runner"
}

variable "gateway_ip" {
  type        = string
  description = "IP Gateway Router Kantor"
}