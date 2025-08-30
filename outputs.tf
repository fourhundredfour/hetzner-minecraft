output "server_ip" {
  description = "Public IP address of the Minecraft server"
  value       = hcloud_server.minecraft.ipv4_address
}

output "server_name" {
  description = "Name of the Minecraft server"
  value       = hcloud_server.minecraft.name
}

output "minecraft_version" {
  description = "Minecraft version deployed"
  value       = var.paper_version
}

output "connection_info" {
  description = "Connection information"
  value = {
    ip_address  = hcloud_server.minecraft.ipv4_address
    port        = "25565"
    server_name = var.server_name
    version     = var.paper_version
  }
}
