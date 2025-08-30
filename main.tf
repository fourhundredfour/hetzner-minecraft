resource "hcloud_ssh_key" "minecraft_key" {
  name       = "minecraft-ssh-key"
  public_key = file("${path.module}/ssh/minecraft.pub")
}

resource "hcloud_firewall" "minecraft_firewall" {
  name = "minecraft-firewall"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "25565"
    source_ips = ["0.0.0.0/0", "::/0"]
  }
}

resource "hcloud_server" "minecraft" {
  name        = var.server_name
  image       = "ubuntu-24.04"
  server_type = var.server_type
  location    = var.location
  ssh_keys    = [hcloud_ssh_key.minecraft_key.id]

  firewall_ids = [hcloud_firewall.minecraft_firewall.id]
  backups      = true

  user_data = templatefile("${path.module}/templates/user_data.sh", {
    paper_version = var.paper_version
    paper_build   = var.paper_build
    server_name   = var.server_name
    max_players   = var.max_players
  })

  labels = {
    app     = "minecraft"
    version = var.paper_version
  }

  depends_on = [hcloud_ssh_key.minecraft_key, hcloud_firewall.minecraft_firewall]
}


