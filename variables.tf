variable "hcloud_token" {
  description = "Hetzner Cloud API token"
  type        = string
  sensitive   = true
}

variable "paper_version" {
  description = "Minecraft server version to deploy"
  type        = string
  default     = "1.21.8"
}

variable "paper_build" {
  description = "Paper server build"
  type        = string
  default     = "55"
}

variable "server_name" {
  description = "Name of the Minecraft server"
  type        = string
  default     = "minecraft-server"
}

variable "server_type" {
  description = "Hetzner Cloud server type"
  type        = string
  default     = "cax21"
}

variable "location" {
  description = "Hetzner Cloud datacenter location"
  type        = string
  default     = "nbg1"
}

variable "max_players" {
  description = "Maximum number of players"
  type        = number
  default     = 20
}
