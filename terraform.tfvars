# Kredensial API Proxmox VE
proxmox_endpoint         = "https://10.6.4.50:8006/api2/json"
proxmox_api_token_id     = "root@pam!root"
proxmox_api_token_secret = "5104802c-ae77-4814-9609-38199d7be596"
proxmox_tls_insecure     = true

# Node & Template Proxmox
proxmox_node_name        = "cloud1"
proxmox_datastore_id     = "local-lvm"
debian_template_id       = "local:vztmpl/debian-12-standard_12.12-1_amd64.tar.zst"

# Keamanan Container
ssh_public_key           = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHtriEEOqb3R9KUB6e73zFNNmC0ByKPyCOuVVhMlqkJj habbiwidagdo@gmail.com"
container_root_password  = "admin123"

# Jaringan Private Kantor
production_ip            = "10.6.4.35/27"
runner_ip                = "10.6.4.36/27"
gateway_ip               = "10.6.4.33"