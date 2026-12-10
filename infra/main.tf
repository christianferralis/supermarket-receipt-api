terraform {
  backend "local" {}
  required_providers {
    docker = { source = "kreuzwerker/docker", version = "~> 3.0" }
  }
}

variable "docker_host" { type = string }

provider "docker" { host = var.docker_host }

data "docker_network" "compose" { name = "supermarket-td_default" }

resource "docker_image" "gatus" {
  name = "ghcr.io/twin/gatus:v5.38.0"
}

resource "docker_container" "gatus" {
  name  = "supermarket-gatus"
  image = docker_image.gatus.image_id

  networks_advanced {
    name = data.docker_network.compose.name
  }

  ports {
    internal = 8080
    external = 3001
    ip       = "127.0.0.1"
  }

  upload {
    file    = "/config/config.yaml"
    content = file("${path.module}/gatus.yaml")
  }
}