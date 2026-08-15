# Look up the platform-uploaded SSH key by name (DO account-scoped, already uploaded)
data "digitalocean_ssh_key" "main" {
  name = "udap-${var.project_name}"
}

resource "digitalocean_droplet" "app" {
  name      = "${var.project_name}-droplet"
  region    = var.region
  size      = var.droplet_size
  image     = "ubuntu-22-04-x64"
  ssh_keys  = [data.digitalocean_ssh_key.main.fingerprint]

  tags = [
    "${var.project_name}-app",
    "ManagedBy:udap"
  ]
}

resource "digitalocean_firewall" "app" {
  name = "${var.project_name}-fw"

  droplet_ids = [digitalocean_droplet.app.id]

  # Allow SSH from anywhere
  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  # Allow HTTP from anywhere
  inbound_rule {
    protocol         = "tcp"
    port_range       = "80"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  # Allow all outbound
  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}
